local manual = {

	s(
		{
			trig = "main",
		},
		fmta(
			[[
  int main(<>)
  {
    <>

    return 0;
  }
  ]],
			{
				c(1, {
					t(""),
					t("int argc, char *argv[]"),
				}),
				i(0),
			}
		)
	),

	s(
		{
			trig = "#inc",
		},
		fmta("#include <<<>>><>", {
			c(1, {
				t(""),
				t("stdio.h"),
				t("stdlib.h"),
				t("math.h"),
			}),
			i(0),
		})
	),
}

local auto = {}

return manual, auto
