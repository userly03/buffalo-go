package actions

import (
	"embed"
	"io/fs"

	"github.com/gobuffalo/buffalo/render"
)

//go:embed templates
var templatesFS embed.FS

var r *render.Engine

func init() {
	sub, err := fs.Sub(templatesFS, "templates")
	if err != nil {
		panic(err)
	}
	r = render.New(render.Options{
		DefaultContentType: "text/html",
		TemplatesFS:        sub,
		HTMLLayout:         "layout/application.plush.html",
	})
}
