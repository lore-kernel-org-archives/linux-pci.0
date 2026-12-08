Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688318;
	b=vDWCDCbM+LN84hzSx996GJN8diV0udtdpL24Tw37Aai90MOr6g3ET4DRd7JlSKhCfSUl
	 uEYKkvkgtnTlu0ux7akBZ8TTPmtknQlLxPJL1zkoydRyKkyYRgjO6bfwjzPMV+lHDPzyt
	 O/G1JTk9iKeg0TZBmpbJ9wbWVBddfLPgyjiXpkf2cRcU8GQ6ez5q65l8U9IvSD/pBHrE2
	 RCaDwrMrqUPdvClaItbqhQA8OP4D9X6LTkSjc+xFMeukFxgC+mgbOOJoG4lWjtS9Y2Rjn
	 +Te5evq+kyVfDxe0kQo16ebrSpRwpwb9yXw0Ds6nQ4nJwngeIs+HSPOcg6x2rwvoLFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688318;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UVwtu5ocRLRcnYatsQcA7hjT2N23MeK+NapOsW7mqQs=;
	b=rBFW+LA1XCT3O/3WDOFO67eAFdhYmIBJ9K4raT+PCTkbUZXZNOQoC4bTMoZrNWtmHcMS
	 N5ffGD1IZ9OFRIazU4X4RdgYwVUfFwfxdqNiaax3WCYckMrXEUPV6rMYceqxyVI2hcy9K
	 68qkPqVWbVUHy1H1vS2/oZN6jJZHdjQScPTwrpR+3FpFzL1Nnu7PLtQkwe3JCtXC3KN7j
	 2uB+F4I/4dgnxg9Ml+5PWMUrdqJOnNG3y4I0Y09XkOsDgZco9IocW6MuXdktKYzKTdQ8A
	 3kM0J+K6dftRBt+YpSeYE29xuy961A4V/MSA4zQ1jJtHN0kxzHLCDfsWdk3hlOPFnRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDJLF9ij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0632B606A31D;
	Tue,  8 Dec 2026 00:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDJLF9ij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7A741F00A06;
	Tue,  8 Dec 2026 00:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796688317;
	bh=UVwtu5ocRLRcnYatsQcA7hjT2N23MeK+NapOsW7mqQs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GDJLF9ijBfQgzgoXNDAayEnalFL7Bc5QzRzqZkcCCzGLLTmBZKKixcdW+9FtnOvhJ
	 Gg/sax6D2AtZZHrI33h5ldX1iPzc6U/z0eYMZdvf1X2c2gNywF/6y71zriCgSW7113
	 fOuYbLoCaFSnS85mP7WSnEBu0lroO4Dml2bEF7qNJFC1lHiTYfexFCAr5KX7U7ThAc
	 J+uWjLOcUf0TfK4d0RQ/3TEhT1asotBpV3UnvnjO6S1BSjeFD2d13jCEor7aykVolZ
	 l4BAlnj6nZAwLQruFsUVRsXXr0PRDvBLDsF+kvhrtSkiAJoRb9lmhMfaF0qUvf8Y4P
	 NKgxsNfXYJglA==
Message-ID: <sashiko-outbox-255431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 24/34] gpu: nova-core: vgpu: add GSP plugin
 communication buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com, joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <ed9770a31c2ac35e6d71a8e1f02529b468e4a3ef.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <ed9770a31c2ac35e6d71a8e1f02529b468e4a3ef.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:05:15 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nova-core: CommBufferRegion::initialize() leaves host_info
  and response stale
- [Medium] nova-core: CommBufferRegion::new() maps unused 2.5 MiB tail
  into BAR1
- [Medium] gpu: nova-core: missing BAR1 posted-write flush in
  initialize()
--

commit aafed4b165e0959fdbe8a594057a4517978c4e0e
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: add GSP plugin communication buffer

This commit adds CommBuffer and CommBufferRegion to describe and map
the vGPU GSP plugin communication buffer through BAR1, check the plugin
boot-ready marker, locate the plugin log regions, and initialize the
control and response regions.

> diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs b/drivers/gpu/=
nova-core/vgpu/gsp_plugin_comm.rs
> new file mode 100644
> index 0000000000000..5aa98fdaf7b9b
> --- /dev/null
> +++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
> @@ -0,0 +1,247 @@

[ ... ]

> +    /// Map the communication portion of a plugin management heap.
> +    pub(super) fn new(
> +        bar_user: &'res BarUser<'res>,
> +        mm: &'res SharedGpuMm<'res>,
> +        management_heap: &VramRegion<'pool>,
> +    ) -> Result<Self> {
> +        let region =3D management_heap.subregion(0..u64::from_safe_cast(=
size_of::<CommBuffer>()))?;
> +
> +        Ok(Self {
> +            map: CommMapping::Mapped(BarMapping::new(bar_user, mm, regio=
n, true)?),
> +        })
> +    }

[Severity: Medium]
Does CommBufferRegion::new() need to map the entire 2.52 MiB CommBuffer
(644 pages) into BAR1?

Only the first three 4 KiB pages (control, response, and message) are
accessed over BAR1 MMIO; plugin_logs() only slices the physical
VramRegion, and the remaining 641 pages (including the 2 MiB migration
buffer) are never touched through BAR1.

Mapping all 644 pages permanently pins ~121 MiB of contiguous BAR1 VA
across 48 VFs instead of 576 KiB, and amplifies synchronous BAR0 PRAMIN
page-table walks by ~215x per map and unmap under the SharedGpuMm and
BarUser::vmm mutexes (~18k BAR0 MMIO ops on map and ~10k on unmap per
instance).  Mapping only the 12 KiB control, response, and message header
while keeping the full VramRegion for plugin_logs() and compile-time
offsets for initialize() would avoid this.

[ ... ]

> +        io_write!(control, .migration_buf_cpu_access_offset, 0);
> +        io_write!(control, .is_migration_in_progress, 0);
> +        io_write!(control, .error_buff_cpu_get_idx, 0);
> +        io_write!(control, .guest_rpc_trace_buff_cpu_get_idx, 0);
> +        io_write!(control, .attached_vgpu_count, 1);
> +        io_write!(control, .is_gr_init_done, 0);
> +
> +        io_write!(control, .message_type, 0);
> +        // Replace the boot-ready marker with the initial RPC sequence.
> +        io_write!(control, .message_seq_num, 0);
> +        io_write!(response, .message_seq_num_processed, 0);
> +        io_write!(response, .result_code, 0);

[Severity: Medium]
Can CommBufferRegion::initialize() leave control.host_info,
response.message_seq_num_received, and the rest of RawResponseRegion with
uninitialized or stale VRAM contents?

When a vGPU instance is destroyed and a later instance reuses the same
management heap VRAM slot, nothing zeroes or scrubs mgmt_heap before
initialize() runs.  Setting attached_vgpu_count to 1 without initializing
control.host_info, or leaving response.message_seq_num_received and the
GSP producer/status fields stale, can cause the GSP plugin to fail
initialization or RPCs if it inspects those fields.

Zeroing the 4 KiB control and response regions before populating the
control fields would avoid exposing stale state to the plugin.

> +        io_write!(control, .version, fw::VGPU_CPU_GSP_CTRL_BUFF_VERSION);
> +
> +        Ok(())
> +    }

[Severity: Medium]
Should CommBufferRegion::initialize() flush its posted BAR1 writes before
publishing control.version and returning?

BAR1 writes are posted asynchronously, and initialize() writes to the
response page (offset 0x1000) immediately before writing control.version
on page 0 without any BAR1 readback.  Because the subsequent BAR0 VF
doorbell in PluginRpc::rpc_call() uses a separate register path and does
not flush prior BAR1 writes, the GSP plugin can observe stale or partially
initialized control and response fields.

Commit "gpu: nova-core: vgpu: add instance boot" already performs a BAR1
readback in clear_plugin_ready() for the same reason.  Adding a BAR1
readback after the response writes and after writing control.version (and
similarly before ringing the BAR0 doorbell on submit) would ensure the
writes reach VRAM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D24
