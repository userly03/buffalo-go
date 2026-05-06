package models

import (
	"encoding/json"
	"time"

	"github.com/gobuffalo/pop/v6"
	"github.com/gobuffalo/validate/v3"
	"github.com/gobuffalo/validate/v3/validators"
	"github.com/gofrs/uuid"
)

// Incidente is used by pop to map your incidentes database table to your go code.
type Incidente struct {
	ID                 uuid.UUID `json:"id" db:"id"`
	EmbarcacionID      string    `json:"embarcacion_id" db:"embarcacion_id"`
	TipoIncidente      string    `json:"tipo_incidente" db:"tipo_incidente"`
	Descripcion        string    `json:"descripcion" db:"descripcion"`
	FechaInicio        string    `json:"fecha_inicio" db:"fecha_inicio"`
	FechaFin           string    `json:"fecha_fin" db:"fecha_fin"`
	Estado             string    `json:"estado" db:"estado"`
	PersonasRescatadas string    `json:"personas_rescatadas" db:"personas_rescatadas"`
	CreatedAt          time.Time `json:"created_at" db:"created_at"`
	UpdatedAt          time.Time `json:"updated_at" db:"updated_at"`
}

// String is not required by pop and may be deleted
func (i Incidente) String() string {
	ji, _ := json.Marshal(i)
	return string(ji)
}

// Incidentes is not required by pop and may be deleted
type Incidentes []Incidente

// String is not required by pop and may be deleted
func (i Incidentes) String() string {
	ji, _ := json.Marshal(i)
	return string(ji)
}

// Validate gets run every time you call a "pop.Validate*" (pop.ValidateAndSave, pop.ValidateAndCreate, pop.ValidateAndUpdate) method.
// This method is not required and may be deleted.
func (i *Incidente) Validate(tx *pop.Connection) (*validate.Errors, error) {
	return validate.Validate(
		&validators.StringIsPresent{Field: i.EmbarcacionID, Name: "EmbarcacionID"},
		&validators.StringIsPresent{Field: i.TipoIncidente, Name: "TipoIncidente"},
		&validators.StringIsPresent{Field: i.Descripcion, Name: "Descripcion"},
		&validators.StringIsPresent{Field: i.FechaInicio, Name: "FechaInicio"},
		&validators.StringIsPresent{Field: i.FechaFin, Name: "FechaFin"},
		&validators.StringIsPresent{Field: i.Estado, Name: "Estado"},
		&validators.StringIsPresent{Field: i.PersonasRescatadas, Name: "PersonasRescatadas"},
	), nil
}

// ValidateCreate gets run every time you call "pop.ValidateAndCreate" method.
// This method is not required and may be deleted.
func (i *Incidente) ValidateCreate(tx *pop.Connection) (*validate.Errors, error) {
	return validate.NewErrors(), nil
}

// ValidateUpdate gets run every time you call "pop.ValidateAndUpdate" method.
// This method is not required and may be deleted.
func (i *Incidente) ValidateUpdate(tx *pop.Connection) (*validate.Errors, error) {
	return validate.NewErrors(), nil
}
