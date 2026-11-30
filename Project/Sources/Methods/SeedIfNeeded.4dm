//%attributes = {"invisible":true}
// SeedIfNeeded -- seeds the demo data set exactly once.
//
// Called by On Startup. The data itself is written by GenerateSampleData.
If (ds.Foods.all().length=0)
	GenerateSampleData()
End if
