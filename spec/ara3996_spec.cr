require "./spec_helper"

describe Ara3996 do
  it "calculates the deterministic demo" do
    r = Ara3996.demo
    r[0].should be_close(8394.1931, 0.01)
    r[1].should be_close(7800.0, 0.01)
    r[2].should be_close(594.1931, 0.01)
    r[3].should be_close(24.0, 0.01)
  end

  it "matches a hand-checked financial case" do
    # i=12%/12=1% monthly, n=12, 1.01^12=1.126825; final 1000*1.126825 + 100*(0.126825/0.01)=1126.83+1268.25=2395.08; contributed 1000+100*12=2200; growth 195.08
    r = Ara3996.calculate(1000.0, 100.0, 12.0, 1.0, 1)
    r[0].should be_close(2395.075, 0.01)
    r[1].should be_close(2200.0, 0.01)
    r[2].should be_close(195.075, 0.01)
    r[3].should be_close(12.0, 0.01)
  end

  it "is educational: no advice, no bank connection, local export/import" do
    page = Ara3996::PAGE
    page.should contain("no personalized financial advice")
    page.should contain("sem recomendação financeira personalizada")
    page.should contain("sin recomendación financiera personalizada")
    page.should contain(%(id="expbtn"))
    page.should contain(%(id="impfile"))
    File.read("README.md").should contain("no personalized financial advice")
    File.read("README.pt-BR.md").should contain("sem recomendação financeira personalizada")
    File.read("README.es.md").should contain("sin recomendación financiera personalizada")
  end

  it "applies the variant factor" do
    Ara3996.calculate(600.0, 300.0, 7.0, 2.0, 3)[0].should be_close(8680.2035, 0.01)
  end

  it "rejects negative inputs and bad variants" do
    expect_raises(ArgumentError) { Ara3996.calculate(-1.0, 1.0, 1.0, 1.0) }
    expect_raises(ArgumentError) { Ara3996.calculate(1.0, 1.0, 1.0, 1.0, 9) }
  end

  it "serves a trilingual page (EN default, PT, ES) with a saved preference" do
    page = Ara3996::PAGE
    page.should contain(%("en"))
    page.should contain(%("pt"))
    page.should contain(%("es"))
    page.should contain("localStorage")
    page.should contain("data-lang=\"pt\"")
    page.should contain("data-lang=\"es\"")
    page.should contain(Ara3996::NAME_PT)
    page.should contain(Ara3996::NAME_ES)
  end

  it "ships three linked READMEs" do
    File.read("README.md").should contain("README.pt-BR.md")
    File.read("README.md").should contain("README.es.md")
    File.exists?("README.pt-BR.md").should be_true
    File.exists?("README.es.md").should be_true
  end

  it "is an accessibility example: skip link, visible focus, aria-live, reduced motion, alt text" do
    page = Ara3996::PAGE
    page.should contain(%(class="skip"))
    page.should contain(":focus-visible")
    page.should contain(%(aria-live="polite"))
    page.should contain("prefers-reduced-motion")
    page.should contain(%(role="img"))
    File.read("README.md").should contain("![demo](assets/demo.gif)")
    File.read("README.md").should contain(%(alt="))
  end

  it "renders a deterministic chart" do
    Ara3996.grafico_svg.should eq(Ara3996.grafico_svg)
    Ara3996.grafico_svg.should contain("<svg")
  end
end
