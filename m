Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698914;
	b=5VSbSpXNfTQrxz2Aq3Af7rNq6zWO24iLpV4ZhqRu43CO6X6GvmPidYc8ssQHGhsxUbj/
	 JCBwMoU1oQIX2niRZ+0NvQ4nk0lMdQvcWJ+5UP1N5ZTj9efOuuSaYZItWH3QgMcBOYnCJ
	 oSw6Jsh31zNc1mM1qYDz1j39K7Fyur8s6OvTrph3W3U9JPdcmykwHhzZTdGMn2gm7GkNM
	 U+mt6mr9yuMdnRPyxdf9iy6J43r9gI76DZaC6NrlrnMmY4+NKsp01/41tYkBLhbcFYLJj
	 e0o8xfLirjpCzebPqKJHhp6ohqKEr484g/q5wfN1T10kECeMyelpMHuYApFkCSc0Bgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698914;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BkbS1po+lr/tLajyRxg4ALfPHpG/mFxn5CVOQuur75s=;
	b=4dtDCom4xq4UXowBVW55eiUGWV3GQ8s/jiWiMyWdb5OfFyQJIV56z4Hn8hpCFmGTLVub
	 IryhP3Mc+Bu/28PkW7JYlQmOe0TK+XuDtnginZnQ6r2pYUmGxgSEWrdfyfd0TxS3xmIkk
	 kUTpKjF5G1xs6v7FFfiEPYvHs5+krRjqvv79+6aBFEKjPqLI3YcuKPlXBDGOXw+N6ZAvQ
	 fxlBQMXypEc+XsYw5M2xvQeYKkIDv8h4e/O+VsbdNdFi/wWfMVz18kvLI/Aez/e593ndm
	 jYydUb250nTQ9cqQkDKKKuTSWJxdwBWm3ftAKWJH8oVyyP1oW674X8x0xxZqeCSVQVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brWG4UMA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9BE606A31D;
	Tue,  8 Dec 2026 03:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brWG4UMA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59E891F00AD7;
	Tue,  8 Dec 2026 03:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698914;
	bh=BkbS1po+lr/tLajyRxg4ALfPHpG/mFxn5CVOQuur75s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=brWG4UMA1HvWaqDb0fkiv45eTkGBw407ak6fWYpSDktDymJbJxMxXFt3OqvBiU7V+
	 KynZ9HqyEDHLkqsTCGUb3yEbxgsO5N74mAeUn/kp4uPo9vSH4bNzlz+dHUcA17xDfm
	 J9LqLexdVr0UQu64VgDCnuuUekDmYzanid+kaQT6+sadQehUYck98Iouhp7xvMv5I+
	 NimsTdJaswRm+VVEtQ4Ju4k19CyWZZq91i92Weix71yqS6uLx1VHpbdECk/2/LndNU
	 knhm2qmD4mLZU3hWb3YhX64G8DEdPrhZLGjoS6wwvq8r+AhIyrsE8MWy9PTYYTsNbj
	 q6ZLnlanWkG7A==
Message-ID: <sashiko-outbox-255673@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 32/34] gpu: nova-core: vgpu: scrub guest VRAM with
 CeUtils
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com, joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <8ac9f4fdb54b5e9d416f172bf1b1dc18d14681fb.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <8ac9f4fdb54b5e9d416f172bf1b1dc18d14681fb.1796642647.git.alkumar@nvidia.com>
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
Date: Tue, 08 Dec 2026 03:01:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] gpu: nova-core: bootload() includes reserved CeUtils CHID in
  num_channels
- [Low] nova-core: vgpu: scrub_guest_fb() maps semaphore after
  submitting each chunk
--

commit e457d78c643fe5c4daa210f634ab750452d7a450
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: scrub guest VRAM with CeUtils

This commit adds CeUtils guest VRAM scrubbing to the vGPU instance lifecycl=
e,
reserving the last channel ID in each instance range for CeUtils and polling
a temporary BAR1 mapping of its semaphore page for each 4 GiB chunk.

> diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-co=
re/vgpu/instance.rs
> index 381c1842d7239..986beac40964c 100644
> --- a/drivers/gpu/nova-core/vgpu/instance.rs
> +++ b/drivers/gpu/nova-core/vgpu/instance.rs

[ ... ]

> @@ -246,7 +288,7 @@ fn configure_plugin(&mut self, dev: &device::Device) =
-> Result {
>              self.dbdf,
>              self.vgpu_type.vgpu_type_id,
>              self.vm_pid,
> -            u32::try_from(self.chids.len()).map_err(|_| EOVERFLOW)?,
> +            u32::try_from(self.chids.len().checked_sub(1).ok_or(EINVAL)?=
).map_err(|_| EOVERFLOW)?,
>              self.num_plugin_channels,
>          )?;

[Severity: High]
Should VgpuInstance::bootload() also subtract 1 from self.chids.len() to
exclude the CeUtils channel ID?

drivers/gpu/nova-core/vgpu/instance.rs:VgpuInstance::bootload() {
    ...
            num_channels: u32::try_from(self.chids.len()).map_err(|_| EOVER=
FLOW)?,
            num_plugin_channels: self.num_plugin_channels,
            channel_mapping: channel_mapping(
                fifo_engine_list,
                u32::try_from(self.chids.start).map_err(|_| EOVERFLOW)?,
            )?,
    ...
}

VgpuInstance::initialize() allocates self.chids.end - 1 to host CeUtils
before bootload() runs and keeps it until teardown().  Passing the full
self.chids.len() from self.chids.start overlaps that host channel ID in
the plugin's boot channel range.

This also contradicts the reduced count sent by configure_plugin(), and
can cause firmware to reject bootload or expose the host scrubber channel
to the guest plugin.

[ ... ]

> diff --git a/drivers/gpu/nova-core/vgpu/scrubber.rs b/drivers/gpu/nova-co=
re/vgpu/scrubber.rs
> new file mode 100644
> index 0000000000000..ade630b5a4907
> --- /dev/null
> +++ b/drivers/gpu/nova-core/vgpu/scrubber.rs

[ ... ]

> +    /// Scrub the complete guest VRAM and wait for semaphore completion.
> +    pub(super) fn scrub_guest_fb(
> +        &self,
> +        dev: &device::Device<device::Bound>,
> +        cmdq: &Cmdq<'_>,
> +        bar_user: &BarUser<'_>,
> +        mm: &SharedGpuMm<'_>,
> +        fb: &VramRegion<'_>,
> +    ) -> Result {
> +        let mut offset =3D fb.range().start;
> +        let end =3D fb.range().end;
> +        while offset < end {
> +            let size =3D core::cmp::min(SCRUB_REQUEST_SIZE, end - offset=
);
> +            let work_id =3D commands::submit_ceutils_scrub(dev, cmdq, se=
lf.gfid, offset, size)?;
> +            wait_scrub_complete(bar_user, mm, dev, self.semaphore_addres=
s, work_id)?;
> +            offset =3D offset.checked_add(size).ok_or(EOVERFLOW)?;
> +        }
> +
> +        Ok(())
> +    }
> +}
> +
> +/// Poll the GSP-owned CeUtils semaphore page through a temporary BAR1 m=
ap.
> +fn wait_scrub_complete(
> +    bar_user: &BarUser<'_>,
> +    mm: &SharedGpuMm<'_>,
> +    dev: &device::Device<device::Bound>,
> +    semaphore_address: u64,
> +    work_id: u32,
> +) -> Result {
> +    let pfn =3D Pfn::from(VramAddress::from_raw(semaphore_address));
> +    let semaphore_map =3D mm.with_locked(|mm| bar_user.map(mm, &[pfn], f=
alse))?;

[Severity: Low]
Can wait_scrub_complete() leave a submitted scrub unawaited if mapping or
validating the semaphore page fails?

Because bar_user.map() and the magic check run after submit_ceutils_scrub()
on every 4 GiB chunk, a BAR1 mapping failure leaves the scrub in flight
unawaited.  For framebuffers larger than 4 GiB, remapping the same
semaphore page on every chunk reopens that window on each iteration.

When scrub_guest_fb() fails, VgpuInstance::initialize() and teardown()
record self.failure and retain the instance's VRAM slot, channel IDs, and
GFID until device removal.  Mapping and validating the semaphore page once
before the loop in scrub_guest_fb() would avoid these failures and remaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D32
