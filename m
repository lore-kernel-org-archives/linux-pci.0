Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695482;
	b=Ce0O1TlXCLdBwcHdk7RkbdtAEy9jqZ71zX2rqlj1WwdK6qIi0UfT+q7SSdi8L/bLZVYV
	 UPU2O1584mDwSpEgkx5i8tPRZg/C7r+23h1ZRvPnlvgUH8Wb5QMycL4fiXpgZ8nRGBgUn
	 YPHQ6XxT60z0MAJIMakz/lWHETK2vn5P+1O4WyTJA0Q+zuYmrNv0jjzho3R6B8wT7j2YJ
	 BxrWLvuL5l67sK+oa1/zLLpVly9jHYUUDw9aloCKsHOfTWxlxlVpcGaa5XOK8YN30QvVn
	 dvJgVqeubxc6SAUmObDbCXGpMaqxHxqPxdHdtUCJ6xo+dQUzTBOAgKFnq7EGZ1mgW0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695482;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CL+IfReDamm9pGXnrUhdVYt2ksMP9yU03erEDKK0Tlc=;
	b=aHrPRuSvS24wFAUD3E4JylFfm5smrUcY8j0mmSPlxA1tjjC2plsEg1LdMstLtVwPyqp2
	 kGWytZVNIKyca2ZwbTlkSNIu/D1p+Z28zP8bw5IDkiYTemOIP57UBk4CmETnkOqaM4lqm
	 xybsoHKnLO8uZtHWL4Knvwf6UsLVxjVtUTRckPQa4Lbvpf4N7AB+KyWcIzunVAjcEOzEg
	 2/sSAYf2CG0HaiIctilTHco0eIPKr617iSXoI7t5HzU0Vc0e5FwtzYbSUVOzU8+zt5FfJ
	 xlzxwk9K6S7wwjtGSy6gMPluUUlGva/RQLazM8T1C+9QQ/EtXnBRE8UbkUWR45aYC1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnfPgoUU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F4E606A31D;
	Tue,  8 Dec 2026 02:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnfPgoUU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 630601F0092B;
	Tue,  8 Dec 2026 02:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695482;
	bh=CL+IfReDamm9pGXnrUhdVYt2ksMP9yU03erEDKK0Tlc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mnfPgoUUoHbG1rbi1Q/WuRkXS/0K1tjXtk+iDyea1WYdo336gsAilFEIJmdoTMbJ0
	 tlI8GmLYLljpnA3hFcWZ707g90JOgr88vYVAj7QxgUFi6DYVwCC8SpIkBWQTDiY10a
	 lmDyM2YMLAoq1sSoOZlZgT35aosiKbxvThq+gji7Orn9TaCbL2x7GHkX8bJI+4FfAU
	 tYc2TFm9BbUemBH4riXnUSeAvAG3W8FUYO97NPkOwGOHQJJQcAxIUf1GTyaNDbZAwd
	 RRr4H3j4RVPDwa20oZeWzMrn8hSTr1vCPazGugKVcxm/UUVUxRfWIJOGlTzR4P4Uoo
	 vaKoFtDar/C0g==
Message-ID: <sashiko-outbox-255589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 28/34] gpu: nova-core: vgpu: negotiate the GSP plugin
 RPC version
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com, joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <eeafe44ac3eee58888eb6f57fba78b9e2ac76fb1.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <eeafe44ac3eee58888eb6f57fba78b9e2ac76fb1.1796642647.git.alkumar@nvidia.com>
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
Date: Tue, 08 Dec 2026 02:04:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] nova-core: missing BAR1 readback flush before BAR0 doorbell in
  rpc_call()
- [Medium] nova-core: stale control and response VRAM in
  CommBufferRegion::initialize()
--

commit ed8d71119c2927df1bae5a00e2059600a6f553c6
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: negotiate the GSP plugin RPC version

This commit initializes the shared RPC communication buffers and submits
the version-negotiation request to the bootloaded GSP plugin during vGPU
instance activation.

[ ... ]

> diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-co=
re/vgpu/instance.rs
> index 0c33888b9b009..9f2d5f1e6326f 100644
> --- a/drivers/gpu/nova-core/vgpu/instance.rs
> +++ b/drivers/gpu/nova-core/vgpu/instance.rs

[ ... ]

> @@ -161,6 +162,8 @@ impl<'res> VgpuInstance<'_, 'res> {
>      fn activate(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
>          let dev =3D vgpu.dev;
>          self.bootload(dev, vgpu.cmdq, vgpu.fifo_engine_list)?;
> +        self.plugin_rpc.init_rpc()?;

[Severity: Medium]
Does CommBufferRegion::initialize() leave stale or uninitialized VRAM in
the control and response regions?

VramBlock::new() does not zero VRAM, and alloc_vram_slot() reuses freed
slots without clearing mgmt_heap.  initialize() sets attached_vgpu_count
to 1 without initializing host_info, and leaves message_seq_num_received
and other response fields untouched.

On cold allocation or slot reuse, firmware can observe uninitialized
memory or stale prior-instance state during version negotiation.  Zeroing
both regions before writing the initial fields would avoid this.

> +        negotiate_plugin_version(dev, &mut self.plugin_rpc)?;

[Severity: High]
Does PluginRpc::rpc_call() need a BAR1 readback to flush posted writes
before ringing the BAR0 doorbell?

CommBufferRegion::initialize() and submit() write the control metadata,
payload, and message_seq_num via posted BAR1 writes with no trailing BAR1
readback.  rpc_call() then rings the BAR0 doorbell via ring_gsp_plugin(),
whose BAR0 readback does not drain prior posted BAR1 writes.

If the doorbell wakes the GSP plugin before those writes reach VRAM,
firmware can read stale control fields or message_seq_num and fail with
EIO or hit the 120-second timeout.  Reading back control.message_seq_num
at the end of submit(), as clear_plugin_ready() does, would order them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D28
