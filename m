Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498869;
	b=YH/Rs32mjSQnEhs9kMoSRTdVDf3VZoNVgXRN0pYq9f1I4OD8vR8PRqw6ugG7CeElm+rE
	 76OwQwg/qARkSxXpNrYbZpjGzmyY31c60xOG6VLs0g0FuSNbkqy4SwoIVLFJIy7Fi/v7B
	 ENYUC766S2Psijp4kHijyhvlix0AkCgu9Kh3jnqYJYLQaXWr2k1e8qEsN6fB3fM5b2ZKD
	 EC6Gf9xMa4uQvZe0T74yXwRJUEZg6KWeTGiLh+6R0le9MeWofF7DS2DbAoloN7DPYc8dw
	 xeWdhNQ4fqm6nsxIPrRIHpdP+9Ki2a0rFly9xiR3WiJ+t5POKL2aOMBvyUgTaBVkWAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DV7BMOcG34GyrxJZRSoGBlFcEQskSXwD21ieZJi6PQI=;
	b=FMaP3BG2UmcVWUf+j5sIJwh+Ndm+f8Dzr+BZfQUmGXrScsj2CxUuZBb8TJ3mZbPqlzYG
	 iNOZNCJZkQELORASP3Ncj6OoZmgI3bWZCc9ZXVcfFeRNLalDLg/CaiEUKxCcUtGIRQCdT
	 vTy1pQ1wjY6K2U5eeFRnsaFLAjxuw8ShkiLCzaErCpFAfRbjatBHpdo9ypV228+WGxUzw
	 sdgK6G9qU0ATdKNitclGEQKwhPFMp6S1c5SEd4i6J53qrjFoinZ6NsThjf7xXA+pzzfrW
	 LjPfZIXXs1KeGh+o447hjAAXK2opQPM1MPuBWaN28rHihevqQase2RWA53QlQAuOKAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GWp0//Fq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B6C6606A31F;
	Mon, 28 Dec 2026 23:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWp0//Fq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95F4C1F000D9;
	Mon, 28 Dec 2026 23:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798498868;
	bh=DV7BMOcG34GyrxJZRSoGBlFcEQskSXwD21ieZJi6PQI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GWp0//FqSpiJx6l/A5OUJhzLvZA/mm978NC19hUB9JRRluJbJEWBYLoBfC9ac3Xdq
	 AwG69+sHgoNNuWMJzGnrh74gv9SAGnwA/tGmIebmPNPeTJiD89/T8zzvf4ywIQojNa
	 //Icw7951F1+H4AGB4R5Qv/+u+yz7biNpLCkG5gCOULNpcAxNHc0UTKjvOGBX2S8PL
	 gz+GQHnPabByDuHiCYq5EE06nVu4aRN3VP7tdg+Ix7ue5qM8CF3pOL/IOj8XbDJSsL
	 i2ou7j4Ik/KYrmU9fgp467cI+NqO8xmw2pCi+NbPKeyTZS4qPm6oX0CNJ5iq1g+gSE
	 Q4taX4RK03qkg==
Message-ID: <sashiko-outbox-290974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/7] rust: pci: rework device enabling API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurice Hieronymus" <mhi@mailbox.org>, "Danilo Krummrich" <dakr@kernel.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, =?utf-8?b?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?= <kwilczynski@kernel.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>, "Alexandre
 Courbot" <acourbot@nvidia.com>, =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Lyude Paul" <lyude.paul@maintainer.cc>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Lucas Costa" <2000.costalucas@gmail.com>, linux-pci@vger.kernel.org, nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
In-Reply-To: <20261228-b4-rust-pci-edu-driver-v6-2-b865661fb8b2@mailbox.org>
References: <20261228-b4-rust-pci-edu-driver-v6-0-b865661fb8b2@mailbox.org>
 <20261228-b4-rust-pci-edu-driver-v6-2-b865661fb8b2@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 23:01:07 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] rust: pci: replacing enable_device_mem() breaks unassigned
  I/O BAR devices
- [Medium] rust: pci: DeviceEnableGuard allows unlocked
  pci_disable_device() drop
- [Low] rust: pci: missing Fixes trailer for enable_device_mem()
  enable-count leak
--

commit b58895a4aecf0870b6224c8fab96531aaa0d7c9e
Author: Maurice Hieronymus <mhi@mailbox.org>

> rust: pci: rework device enabling API
>
> `enable_device_mem()` wraps the unmanaged `pci_enable_device_mem()` and
> has no disable counterpart, so the enable count is leaked on driver
> unbind and the device does not come back up on a subsequent probe.
>
> Replace it with `enable_device()`, which wraps `pci_enable_device()`
> and returns a `DeviceEnableGuard<'a>`: dropping the guard runs
> `pci_disable_device()`. The guard borrows the device's bound scope
> (`&'a Device<Bound>`), so it cannot outlive the driver binding, and
> since it is the only way to enable the device from safe code, the
> enable count always stays balanced.
>
> Obtaining the guard still requires a `&Device<Core>`, i.e. a bus
> callback. Unlike `pci_enable_device_mem()`, `pci_enable_device()`
> enables I/O and memory resources.
>
> Convert nova-core and the SR-IOV samples, storing the guard as the last
> field of the driver data so the device is disabled only after everything
> else is torn down.
>
> Link: https://lore.kernel.org/rust-for-linux/DJOEYVBS17MJ.1YD3TNGQBWHNK@k=
ernel.org
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>

[Severity: Low]
This fixes a pre-existing enable-count leak on driver unbind.  Should it
include a Fixes tag pointing to the commit that introduced
enable_device_mem()?

  Fixes: 1bd8b6b2c5d3 ("rust: pci: add basic PCI device / driver abstractio=
ns")

[ ... ]

> diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
> index 88f4e1cd5a9aa..6ba92609a88ec 100644
> --- a/rust/kernel/pci.rs
> +++ b/rust/kernel/pci.rs
> @@ -827,6 +827,26 @@ pub fn driver_has_sriov_configure(&self) -> bool {
>      }
>  }
> =20
> +/// A guard that keeps the device's I/O and memory resources enabled.
> +///
> +/// # Invariants
> +///
> +/// The device's enable count was incremented once for this guard; dropp=
ing the guard decrements
> +/// it again.
> +#[must_use =3D "if unused, the device will be immediately disabled"]
> +pub struct DeviceEnableGuard<'a> {
> +    dev: &'a Device<device::Bound>,
> +}
> +
> +impl Drop for DeviceEnableGuard<'_> {
> +    #[inline]
> +    fn drop(&mut self) {
> +        // SAFETY: `self.dev.as_raw()` is a valid pointer to a `struct p=
ci_dev`, and by the type
> +        // invariant this guard holds one increment of the device's enab=
le count.
> +        unsafe { bindings::pci_disable_device(self.dev.as_raw()) };
> +    }
> +}
> +
>  impl<'a> Device<device::Core<'a>> {

[Severity: Medium]
Can safe Rust code drop DeviceEnableGuard without holding device_lock?

DeviceEnableGuard holds &'a Device<device::Bound>, which is Sync, so safe
code can move the guard out of driver data (e.g. into a Mutex<Option<...>>)
and drop it while bound without holding device_lock.  Once enable_cnt hits
zero, pci_disable_device() mutates device state without locking:

CPU0 (driver thread, unlocked)    CPU1 (Core callback, device_lock)
drop(DeviceEnableGuard)
  pci_disable_device()
    enable_cnt: 1 -> 0
                                  enable_device()
                                    pci_enable_device()
                                      enable_cnt: 0 -> 1
                                      do_pci_enable_device()
    do_pci_disable_device()       set_master()
      PCI_COMMAND RMW               dev->is_busmaster =3D 1
    dev->is_busmaster =3D 0         <-- data race on pci_dev bitfield

Because is_busmaster shares a 32-bit C bitfield word in struct pci_dev with
fields such as msi_enabled, msix_enabled, and state_saved, an unlocked drop
is a C bitfield data race and can corrupt PCI_COMMAND or bus-mastering
state against concurrent Core callbacks or PCI PM.

Following VfRegistration::new() in rust/kernel/pci/iov.rs, could
enable_device() require an unsafe contract that the guard stays in driver
private data (so Drop only runs under device_lock), or use devres?

> @@ -840,10 +860,18 @@ pub fn sriov_get_totalvfs(&self) -> Option<NonZero<=
u16>> {
>          NonZero::new(total_vfs as u16)
>      }
> =20
> -    /// Enable memory resources for this device.
> -    pub fn enable_device_mem(&self) -> Result {
> +    /// Enable I/O and memory resources for this device.
> +    ///
> +    /// The device stays enabled for the lifetime of the returned guard;=
 dropping the guard
> +    /// disables the device again. The guard borrows the device's bound =
scope, so it cannot
> +    /// outlive the driver binding.
> +    #[inline]
> +    pub fn enable_device(&self) -> Result<DeviceEnableGuard<'_>> {
>          // SAFETY: `self.as_raw` is guaranteed to be a pointer to a vali=
d `struct pci_dev`.
> -        to_result(unsafe { bindings::pci_enable_device_mem(self.as_raw()=
) })
> +        to_result(unsafe { bindings::pci_enable_device(self.as_raw()) })=
?;
> +
> +        // INVARIANT: `pci_enable_device()` succeeded, so the enable cou=
nt was incremented once.
> +        Ok(DeviceEnableGuard { dev: self })
>      }
> =20
>      /// Enable bus-mastering for this device.

[Severity: Medium]
Does removing enable_device_mem() and switching callers to enable_device()
regress probe on systems where a device's legacy I/O BAR is unassigned?

pci_enable_device() enables both IORESOURCE_MEM and IORESOURCE_IO, so
pci_enable_resources() returns -EINVAL if any standard I/O BAR is
unassigned or unclaimed.

On platforms without PCI I/O port windows (such as ARM64 or RISC-V hosts),
memory-only drivers like nova-core and the Intel 82576 SR-IOV PF sample
(whose C igb_probe() explicitly uses pci_enable_device_mem()) will fail to
probe.

Since pci_disable_device() pairs with both pci_enable_device() and
pci_enable_device_mem(), could enable_device_mem() be kept returning
DeviceEnableGuard so memory-only drivers do not require I/O BARs?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-rust-pc=
i-edu-driver-v6-0-b865661fb8b2@mailbox.org?part=3D2
