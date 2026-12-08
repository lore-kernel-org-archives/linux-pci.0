Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690364;
	b=efF+xkXTCJ5vgMi7hqoTi+gWgWWRZkF7C2vdPL2+C3UAkF29YAX/eoaa/EExu2tSNKkF
	 X8imvGXiTJqVSjHC2uTP6EQVQTCMLMeA9q0sgJs3D7DAbvIBthgv0sLbhLcERnHMhz994
	 w8RtISHedUXD0Cp2FTnwsHbguVHeGmGA7CCsB5aFgVYFTcFZow33+ErgPCl3x9AAR28Ov
	 sSUQEmvWxJLirs30YB3ySdKR3jMBuvfchjz7Gnoe7cuBKBmdmEfKnsOL053FtEp0bD6KJ
	 Hxr0fgGTfqt4woHBrP/MI2LvWapudOoXaEmXaJOeCTzBIOLUMthlMpVzDHdNjS4jn+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VRFe+zfdnmXEUbUyzaPjADj24WzqIfB1g/q3BwhXCzE=;
	b=Ukbu8Fu97GeWqe1F2XI9TIDgec4DKMI+EFMhrvePoUQIiaNHzROYuoE4tGsaCGeTqqdq
	 NEZHEt/zlpYuTgn/TYChvUSi1N1iWm7k/KlpeNLf1HIVLYqtbUEio7KtX0MPi2V7cufCg
	 JX57A2m05ZVK7A+1yna0tzHWbmo+vVjdq/HERz6dJvkM7DQKRoX6JkzRM1LXzsexxl735
	 BzKoKnfCEd4ovmawOcQ+hhZLEB9oLcy2Die0oghkJ2y73ZwWm/S+4Gg4tDNwUNNDoa0si
	 BwGx0djTOoJ5Ni6+vzvvNztFXwc9J6mfWX7lffdSR7PxikIH9HmlovrpMzXH1aAKMAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kofuHNBN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D061C606A688;
	Tue,  8 Dec 2026 00:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kofuHNBN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89CE61F00A06;
	Tue,  8 Dec 2026 00:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796690364;
	bh=VRFe+zfdnmXEUbUyzaPjADj24WzqIfB1g/q3BwhXCzE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kofuHNBNAZv0Uh2ugjRSeXbJ8gRcCqYjmPFEWGVT8vbO8DPeuUdgqm3TDT+Xa0Gug
	 uVBoQbWniNBD+qfEXxUHcHr0MuFFL473bGE4Yiw6cYTIWzgkj7v9uP112lUju70SZg
	 vfW+kt5SOQfNabCGI5jFlkOIj8d47Ez09jp+bj+iAv9xe9fkShocSdaUTCn1nqMHzJ
	 4JF4zPtDzaJ65qUtJjj3BL731qxdJtkZZlXE0vSrmVXopaRHiBILq9cx2CU9UV8TF7
	 Fs4SJa+xg9hIyBfmn9WJlreDjkJUJzrOdgAwwDGzs35MfjqulDerFdCZATXMc+KGO1
	 vapkYPiPIQyhQ==
Message-ID: <sashiko-outbox-255474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 25/34] gpu: nova-core: vgpu: add instance boot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com, joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <8aa93d75036bec0f352d37232b7feaa9e041022d.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <8aa93d75036bec0f352d37232b7feaa9e041022d.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:39:22 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nova-core: send_bootload() hides firmware rejection from
  teardown rollback
- [Low] gpu: nova-core: wait_plugin_ready() duplicates
  read_poll_timeout()
--

commit e1032e15023f74b0f7f369444beba81f2d4739a4
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: add instance boot

This commit retains the command queue and memory references in
VgpuManager, maps the plugin communication buffer during instance
allocation, and bootloads the GSP vGPU plugin before waiting for its
ready marker.

> diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-co=
re/vgpu/commands.rs
> index f554f8248546f..a255c2ba4c06a 100644
> --- a/drivers/gpu/nova-core/vgpu/commands.rs
> +++ b/drivers/gpu/nova-core/vgpu/commands.rs

[ ... ]

> @@ -122,3 +128,33 @@ fn read(payload: &mut MessagePayload<'_>) -> Result<=
Self, Self::InitError> {
>          Ok(properties)
>      }
>  }

[ ... ]

> +/// Send BOOTLOAD and check its firmware status.
> +pub(super) fn send_bootload(_dev: &device::Device, cmdq: &Cmdq<'_>, payl=
oad: &[u64]) -> Result {
> +    cmdq.send_gmc_command(BootloadPluginTask(payload), |_| Ok(()))?
> +        .map_err(|_| EIO)
> +}

[Severity: Medium]
Should send_bootload() distinguish an explicit firmware rejection
(Ok(Err(_))) from a transport error (Err(_))?

Because both collapse into a plain Result, commit "gpu: nova-core: vgpu:
add instance shutdown" sets needs_teardown unconditionally before calling
send_bootload().  When firmware rejects bootload, rollback teardown still
sends a shutdown command for a plugin that never booted.

That stalls for up to 10 seconds under the instances mutex waiting for
shutdown completion, and on timeout aborts before freeing CeUtils and
unmapping BAR1.  The failed instance then stays in the registry until
unbind, leaking its resources and failing retries with EEXIST.

Returning a typed error like CeUtilsAllocError from commit "gpu:
nova-core: vgpu: add CeUtils commands" would let bootload() skip teardown
when firmware explicitly rejected the request.

[ ... ]

> diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-co=
re/vgpu/instance.rs
> index 06a952676cf99..607a3d02a4a7b 100644
> --- a/drivers/gpu/nova-core/vgpu/instance.rs
> +++ b/drivers/gpu/nova-core/vgpu/instance.rs

[ ... ]

> @@ -29,6 +47,49 @@
>      VgpuManagerInner, //
>  };

[ ... ]

> +fn wait_plugin_ready(dev: &device::Device, comm: &CommBufferRegion<'_, '=
_>) -> Result {
> +    let start =3D Instant::<Monotonic>::now();
> +
> +    loop {
> +        if comm.is_plugin_ready()? {
> +            dev_dbg!(dev, "vGPU plugin ready after {:?}\n", start.elapse=
d());
> +            return Ok(());
> +        }
> +        if start.elapsed() >=3D PLUGIN_READY_TIMEOUT {
> +            return Err(ETIMEDOUT);
> +        }
> +        fsleep(Delta::from_millis(1));
> +    }
> +}

[Severity: Low]
Could wait_plugin_ready() use kernel::io::poll::read_poll_timeout() instead
of open-coding the polling loop?

read_poll_timeout() is already used elsewhere in nova-core and
unconditionally calls might_sleep() before the first poll (so
CONFIG_DEBUG_ATOMIC_SLEEP catches invalid contexts even on an immediate
ready hit) as well as cpu_relax() between iterations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D25
