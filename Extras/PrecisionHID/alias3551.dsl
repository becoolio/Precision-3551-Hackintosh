DefinitionBlock ("", "SSDT", 2, "DELL", "TPD3551", 1)
{
    External (_SB_.PCI0.I2C1.TPD1, DeviceObj)
    External (_SB_.PCI0.I2C1.TPD1.SBFB, BuffObj)
    External (_SB_.PCI0.I2C1.TPD1.XCRS, MethodObj)
    Scope (_SB.PCI0.I2C1.TPD1)
    {
        Name (SBFA, ResourceTemplate ()
        {
            Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, ,, ) { 0x28 }
        })
        Method (_CRS, 0, Serialized)
        {
            If (_OSI ("Darwin")) { Return (ConcatenateResTemplate (SBFB, SBFA)) }
            Return (XCRS ())
        }
    }
}
