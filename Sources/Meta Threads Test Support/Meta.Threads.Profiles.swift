public import Meta_Threads

extension Meta.Threads.Profiles {
    public static func holding(_ profile: Meta.Threads.Profile) -> Self {
        Self(me: { _ throws(Meta.Threads.Failure) in profile })
    }
}
