Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647064;
	b=u8AShofK3kUiFa+Uzkd+xJmL8w6Zk97b0XFJvP7QvHb5OTlqKvoohf0HW+Zpp5WOXmCn
	 xA93lv/rhbMYp8r352xfHjxHNAwgopdL559/yGr7I2vNyuyv1I4Gj2ogvI/BrJGULbbfd
	 APAC5eIlhAEKoeHYz9Ro8sByTdxF3j7JQCsNqs+RPVyqAb7lG4dKsyfwdJ+AFm5GVqrQh
	 WRFxrDBR7+WgvJPjq005IbDYxmFc5hi17LtdoRmPVvsEWHi7ch47bmW25mSxO0oHpfXGC
	 ZWRvV3h0Gtplld2adYtF7U+IvyZm4flFfpmR02eVVBQ1uC19+sl0yH4PG8Qwddql6WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647064;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:Subject:Cc:To:References:
	 In-Reply-To;
	bh=0lTWg3I34Vv0YCWjERi9PdxlCIikPIqFP0Fh2FoPIeE=;
	b=GRiEdlSG92AySiuRmfpM1ueQiIGFCeSgwrMg3HGLvFarkfmvGT5UZMO2TKr1JIsERvSy
	 Th4B3pPx2bMEq3bHdtrKypXUMI+TcBIgRLDWVNUj3LpSYqNR4ZHEezXNjouj6qWL3lw/1
	 VvThVCww5p0UR8eKvhT98vO6Rf+j6ZXiy6J4wv1QNzRdVfirMiBOzSg1CPL5d2MYbPcpP
	 YrkvGKUCrvhGHV9aFuJU+9rKf+JVE5tAIHA5OaHx/3gYDlGHUMdLirPWSHUT9I7hx0uZu
	 tbgNM4ns4twHgjAakrFdLwScHU5gibXuosuh13fUWOua7tpyfr6P6n2cDD7brXqQ9Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UUm0Er/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD195606A683;
	Wed, 30 Dec 2026 16:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUm0Er/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33B0B1F000DA;
	Wed, 30 Dec 2026 16:10:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647064;
	bh=0lTWg3I34Vv0YCWjERi9PdxlCIikPIqFP0Fh2FoPIeE=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=UUm0Er/o+VuiPSU53vp9oGzjeeOgOIgO1Qkv06dF0qmShloEkwh9zqpcO3jRQr4Ee
	 bFPKOf0EBJK26gNS9mnBpg4KzHSYUuRuMTJMpcOsyJ7PnCEr7p13hjBc1MBR3gi53G
	 DvPX6ty8jHLxRsO6P0/nkTpNHPhvmi1C1fm8/UygSFAlq4z47HO3el7CEAlHY7tYo+
	 M8n76tueJ/lGdT/UwLRlKgG07OTgi/hKzRddLvJBLpVPksGFy5XO/k9hseA5/QhS2r
	 13N4pQwjcanPkmlQzk/q/+dXaDbp6s6UArRMCviKarf15gSOIq08Pjw+ThvY7vdvWx
	 bFu8A2sO4P7rg==
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 30 Dec 2026 17:10:54 +0100
Message-Id: <DNY761XTLSLO.3T4WVMZKER4SX@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v6 1/1] gpu: nova-core: add fwctl driver for firmware
 control interface
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <markus.probst@posteo.de>,
 <jhubbard@nvidia.com>, <apopple@nvidia.com>, <joelagnelf@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, <xinmengs@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>
References: <cover.1798620169.git.alkumar@nvidia.com>
 <22165a091f415e1a5dca886687af767060f05465.1798620169.git.alkumar@nvidia.com>
In-Reply-To: <22165a091f415e1a5dca886687af767060f05465.1798620169.git.alkumar@nvidia.com>

On Wed Dec 30, 2026 at 10:30 AM CET, Alok Kumar wrote:
> diff --git a/drivers/gpu/nova-core/Kconfig b/drivers/gpu/nova-core/Kconfi=
g
> index 2e11e46c99c7..457e0213bd05 100644
> --- a/drivers/gpu/nova-core/Kconfig
> +++ b/drivers/gpu/nova-core/Kconfig
> @@ -17,6 +17,18 @@ config NOVA_CORE
> =20
>  	  If M is selected, the module will be called nova-core.
> =20
> +config NOVA_CORE_FWCTL
> +	bool "Firmware control for Nova Core"
> +	depends on NOVA_CORE && FWCTL=3Dy
> +	select RUST_FWCTL_ABSTRACTIONS
> +	default y
> +	help
> +	  Enable a firmware control device for each Nova GPU. Userspace tools
> +	  can use it to query supported vGPU types and manage their assignments=
.
> +	  The FWCTL framework must be built into the kernel.
> +
> +	  Say N to omit the firmware control endpoint.

I don't want this to be behind a Kconfig, it increases the test matrix and =
I
(currently) don't see any value excluding this code from the build.

In the majority of cases the plugged-in GPU isn't known in advance and coul=
d
very well support vGPU, so this should generally be enabled.

I could imagine some embedded use cases (e.g. with Tegra chips) in the futu=
re
where we truely don't need FWCTL. But even then I'm not sure it matters too=
 much
pulling in FWCTL, as it is as tiny as a subsystem can be.

In any case, we can always add a Kconfig later on if we really need to. But=
, if
we start considering this, I'd rather have this decoupled properly by movin=
g it
on the auxiliary bus.

I also don't think that at this point we can entirely rule out that we won'=
t use
FWCTL for things that are not vGPU exclusive, so let's just keep it within
nova-core for now, without Kconfig.

> @@ -178,6 +190,22 @@ fn probe<'bound>(
>                      NovaCoreApi::new(pdev, gpu),
>                  )?
>              },
> +
> +            #[cfg(CONFIG_NOVA_CORE_FWCTL)]
> +            _fwctl: {
> +                let fwctl_dev =3D fwctl::Device::<NovaCoreFwCtl>::new(pd=
ev.as_ref())?;
> +
> +                // SAFETY: The device is newly allocated, unregistered, =
and parented to `pdev`.
> +                // The self-referential borrow keeps `gpu` alive until f=
wctl is unregistered
> +                // and its callbacks are drained. `NovaCore` is dropped =
before `pdev` unbinds.
> +                unsafe {
> +                    fwctl::Registration::new(
> +                        pdev.as_ref(),
> +                        &fwctl_dev,
> +                        NovaCoreFwCtlData::new(gpu.get_ref().cmdq()),
> +                    )?
> +                }
> +            },

What happens if a user issues RPCs when the GPU is not in vGPU mode? We sho=
uld
not register the fwctl class device when the GPU is not in vGPU mode.

Thanks,
Danilo
