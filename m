Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694328;
	b=sw0KhOgE05WWkaslUykJ3e9B6c7BuhZ9iGXrHgvKKFVsZaJfhitDAkZHvfLt5qx8QURM
	 kYFHODzAMrfXkpWbV3u287KQ2cHjFMN5KtKRg7K+VGoRkl+ahfjzv2YREzLBp8Fez+PCq
	 SaKgR2aZYnnL9HwfZ6CXlBAXDM7IsAX9/UBFtTcaNj9P0QFQxDumt4gKFODpLTcN6GSjZ
	 7VMnXq3sa3X70qcbDXelIJTW3YMdVHtCW1HgOFwMZbMuNuhfhTyMB6lJUCiAgCsMe2fNh
	 2MPp0KjaWdVngathh8E2Lk9vyfwbvD9tIAwGdHM72IyQzKsTnN8B/ujkVAv0iUiUQtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WyX3UyTPwMSCmq3AS/jf5c7dD+MCrAJzvvi4H/JQ+XU=;
	b=f+jVkC74hFeA1nJD4fDQJHFTCeUGBhB6Fc7sAj9IxMzEN3YrZCevNtmOOrd9pT3xe1+l
	 fxVDi3d+6BqcEwzPpcs59ca5xwgZMALV/61Y0Ywyop+kREW6iTl+AYmR3V272NQkoLBvQ
	 XH2vY9cWLRSt1WmKFkXR2p+5v+DiPN3jL2TArnZHaCE736OTMLUYAEzdIm9tQhRtqZjks
	 iypxvyF6Rr+1B+sVf1FZKkxhgAwA9YZ5BValJv78k6eY/6j3pyK2OP8TXSjLqFwzpNmnw
	 tnwAaXgYFt0rmFqzND828dOSB7zBXuHR7QHFUOyVFcmouldW0P6bjWHwRx55Zes3FfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2EHPKWJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64AB606A31D;
	Tue,  8 Dec 2026 01:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2EHPKWJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E930D1F0092B;
	Tue,  8 Dec 2026 01:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694327;
	bh=WyX3UyTPwMSCmq3AS/jf5c7dD+MCrAJzvvi4H/JQ+XU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F2EHPKWJWzuhUHnrTGfa9xYFt9AOSz+OAhfUrh0LOoSQsUrlNTBr6DgOtJIXSrLUw
	 mg9Wi7nc9Kco5Fnas1YtEfauv1th8ik+YFTTedMdB9eJDL1ZYpV3AEE+DgOjpGoKMs
	 1mZOO39FdWjl8XjauqRnl0zG4L2/2EXg3IuHqJxLpDpHJk8te7SKGcgyiFPkTDRWad
	 NlYs4rz37c+7lOY6N6BxiKMwN57tIUdIDticWFeOdIIe/0fz+XKY8IJiHp5HAzPzf2
	 RgffqYgos2V0xEaxk/q2bwV+UGAFSHEgzcz/xMg2w2Uk9VF00LP4v5jMWZaEu9chI9
	 taQr6HIBDsCXg==
Message-ID: <sashiko-outbox-255552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 27/34] gpu: nova-core: vgpu: add GSP plugin RPC
 transactions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com, joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <872cb8fa62522d458349f4cc203ced6a1f03fbbf.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <872cb8fa62522d458349f4cc203ced6a1f03fbbf.1796642647.git.alkumar@nvidia.com>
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
Date: Tue, 08 Dec 2026 01:45:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] gpu: nova-core: missing BAR1 readback before BAR0 doorbell in
  submit()
- [Low] gpu: nova-core: unnecessary try_write_reg/try_read in
  ring_gsp_plugin()
--

commit 4d59098fc8f001c2dbc716fa68d40a6177e6de76
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: add GSP plugin RPC transactions

This commit adds PluginRpc to manage GSP plugin RPC transactions over
the shared BAR1 communication buffer and BAR0 VF doorbell, wiring it
into VgpuInstance in place of raw CommBufferRegion ownership.

[ ... ]

> diff --git a/drivers/gpu/nova-core/regs.rs b/drivers/gpu/nova-core/regs.rs
> index 050054a2b23dd..867fc591b43d4 100644
> --- a/drivers/gpu/nova-core/regs.rs
> +++ b/drivers/gpu/nova-core/regs.rs

[ ... ]

> @@ -39,6 +43,31 @@
>      pub(crate) NV_PBUS_SW_SCRATCH(u32)[64] @ 0x00001400 {}
>  }
> =20
> +// VIRTUAL_FUNCTION
> +
> +register! {
> +    base: NovaRegisters;
> +
> +    // PF BAR0 exposes the virtual-function register window at 0x00b8_00=
00.
> +    pub(crate) NV_VIRTUAL_FUNCTION_PRIV_DOORBELL(u32) @ 0x00b8_2200 {
> +        31:0 handle;
> +    }
> +}
> +
> +impl NV_VIRTUAL_FUNCTION_PRIV_DOORBELL {
> +    const DOORBELL_STRIDE: u32 =3D 32;
> +    const DOORBELL_VECTOR: u32 =3D 17;
> +
> +    /// Notify the GSP plugin for the given guest function and read back=
 the doorbell.
> +    pub(crate) fn ring_gsp_plugin(bar0: Bar0<'_>, gfid: u16) -> Result {
> +        // A `u16` GFID produces a handle of at most 0x1f_fff1, which fi=
ts in `u32`.
> +        let value =3D u32::from(gfid) * Self::DOORBELL_STRIDE + Self::DO=
ORBELL_VECTOR;
> +        bar0.try_write_reg(Self::zeroed().with_handle(value))?;
> +        bar0.try_read(NV_VIRTUAL_FUNCTION_PRIV_DOORBELL)?;
> +        Ok(())
> +    }
> +}

[Severity: Low]
Can ring_gsp_plugin() use bar0.write_reg() and bar0.read() instead of
try_write_reg() and try_read()?

NV_VIRTUAL_FUNCTION_PRIV_DOORBELL is at a fixed offset inside Bar0's
16 MiB NovaRegisters region, so the infallible accessors keep
compile-time bounds checking, match the other NovaRegisters callers in
nova-core, and drop the unreachable Result error path.

[ ... ]

> diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs b/drivers/gpu/=
nova-core/vgpu/gsp_plugin_comm.rs
> index ce14b315c8e99..70e09450f7848 100644
> --- a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
> +++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs

[ ... ]

> @@ -227,6 +228,38 @@ pub(super) fn initialize(&self) -> Result {
>          Ok(())
>      }
> =20
> +    /// Copy and publish one RPC request to firmware.
> +    pub(super) fn submit(&self, message: RpcMessage, sequence: u32, data=
: &[u8]) -> Result {
> +        let comm =3D self.view()?;
> +        let control =3D io_project!(comm, .control.__bindgen_anon_1);
> +        let buffer =3D io_project!(comm, .message);
> +
> +        if data.len() > buffer.size() {
> +            return Err(E2BIG);
> +        }
> +        io_project!(buffer, [try: ..data.len()]).copy_from_slice(data);
> +
> +        // CAST: `RpcMessage` has a `u32` representation.
> +        io_write!(control, .message_type, message as u32);
> +        io_write!(control, .message_seq_num, sequence);
> +
> +        Ok(())
> +    }

[Severity: High]
Does submit() need a BAR1 readback of control.message_seq_num before
returning?

PluginRpc::rpc_call() immediately rings NV_VIRTUAL_FUNCTION_PRIV_DOORBELL
over BAR0, and ring_gsp_plugin() only reads back BAR0.  Because posted
BAR1 writes travel through the VRAM path rather than the BAR0 PRI path,
the doorbell can overtake them.

Firmware can then observe a stale message_seq_num and ignore the
doorbell, causing wait_response() to stall for 120 seconds until
ETIMEDOUT and leaving the instance's VRAM slot and channel IDs wedged
until device removal, or read stale payload data.

CommBufferRegion::clear_plugin_ready() in this same file already reads
back control.message_seq_num for the same reason; initialize() also
writes control and response fields over BAR1 without a readback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D27
