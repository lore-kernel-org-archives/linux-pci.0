Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410277;
	b=E+8x9hRhw0IAZPnIEMszW5LF0wXA5fdD5X0t31Wb9nBYXgINHgDjts3+3bDZPuV0XeFK
	 UerDVzVJEf8RnS2hGB74/ywDFfwRZZ52Sm7UZvPaA9T2JxVhqPSRzIqNe0OvbK5swd2dY
	 3TqsXAJsE6yLjQev0/CxdNiWvDcMnWYys4MM5t8IJxW6CbzNQYy2sLPQPoN0Ge85UNDgc
	 gQEB5YMcDH2/bFx0Jl988QdQw2ye1Fe1i2T9esuwisTmQXNbQWh7RWeKjM9egcRsvWv9N
	 YJsVEfTZo/oz97U8RTZHSQEOOg3hqCMJZybOoFx2zh/vRFgUQoYxkPXFTasMlS6n3ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410277;
	h=Received:DKIM-Signature:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:Mime-Version:Content-Transfer-Encoding:References:In-Reply-To;
	bh=zDQBM3SXtGd5Qo8KrFtFEIhXdvZfShnQHeQwbxjlC4E=;
	b=hHjz0CBQwECskLpqt2ohtMR/CL4nHBtqVvfzTaWE/wEv2aQ5DDGO3PCv4SZgffyMjEET
	 Zl5e2bbSF33dLlTiegNp4N+jXQN+/xQdF0Lo8o8dgw2NOmmn5TVqptIAAKvpmoHw1YY7z
	 9OHyJjyE99qZxzKiBYgv5YRzguNSiM6AU4JEmghtGFBQfJyxlYjXyG08QEppL0L7qT8/y
	 5z48kKPFDgbk80kQffqVCOOSUm3IQLUX8Oi53jvx//nhc0YfDMGXHVUWpcn7ux6OGwkoY
	 phuQ6pkRib6dkhnWrSXDIbP/c2KpuOtUWVNWJCAf8RN+4LUWCUUnkF/YGq7kCKWWcKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gEYt/kcZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD39606A31F;
	Sun, 27 Dec 2026 22:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEYt/kcZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83E4E1F000D9;
	Sun, 27 Dec 2026 22:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798410276;
	bh=zDQBM3SXtGd5Qo8KrFtFEIhXdvZfShnQHeQwbxjlC4E=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=gEYt/kcZ5jEdNndWtakDYySM40yIcisqO+m38kALT1m/LrHvAl97dvXWnJeZcErnN
	 n/IOuN3EB1kBIDvpdujnzETUutbOwLOgnYnQolSEzPdGy1XYFnMNrY++iPEwUE3C9I
	 iDgCfGkmO+EUeypUYc2JRwfHGeGO0hQQWMT4m/VJii4DLYtRe06hkiHnLe1A+7Pi9C
	 4yGxVNQpF8fRqDs+tTGlJCIoj3EFQE8d8QgAGlhM4er5P5rKy0mgG+dhliqt9fDu+b
	 xTYdjyW0T8fdCBJOuu5nZu/4SJznbtXVtnm1vg6XqlPfZpWNvJF2GN7tET+iJhhQ1A
	 R2hHT2cADwcxQ==
Content-Type: text/plain; charset=UTF-8
Date: Sun, 27 Dec 2026 23:24:32 +0100
Message-Id: <DNVV8HI4CQ1P.1W0P51QHXOF91@kernel.org>
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA
 GPUs
Cc: "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Silas_M=C3=BCller?=
 <github@silasmueller.de>, "alex@shazbot.org" <alex@shazbot.org>,
 "jgg@nvidia.com" <jgg@nvidia.com>, "kevin.tian@intel.com"
 <kevin.tian@intel.com>, "kwankhede@nvidia.com" <kwankhede@nvidia.com>,
 "airlied@redhat.com" <airlied@redhat.com>, "simona.vetter@ffwll.ch"
 <simona.vetter@ffwll.ch>, "aliceryhl@google.com" <aliceryhl@google.com>,
 "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
 "bhelgaas@google.com" <bhelgaas@google.com>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>, "nova-gpu@lists.linux.dev"
 <nova-gpu@lists.linux.dev>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "nouveau@lists.freedesktop.org"
 <nouveau@lists.freedesktop.org>, "linux-pci@vger.kernel.org"
 <linux-pci@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "zhiw@nvidia.com" <zhiw@nvidia.com>
To: "Arthur Rasmusson" <arthur@vgpu.io>
From: "Danilo Krummrich" <dakr@kernel.org>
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
References: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io> <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org> <wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io> <1725902202.211188.1798014227305@webmail.strato.de> <dJvMI4I5o5J2-6pnZQMOriQjOIDf7YnXqItGHJVC9rqrQ4UFUq6xu58W_-fWZItSWdRtI3R0F3ajAFnrXJOMM1Fj6iIanCX0ktjK7xIGpfM=@vgpu.io> <DNSK6003BFIG.FBZX2NJH6V8L@nvidia.com> <FF7qWc06EUKtNuXR4Zg5oDfwS4JpH2HAEkxBUZKeaDXawI-32JyjfK9BGzysZ_B8UDV0SwnhY71FiQqRIdDwRxo_lJrwgf9zNmIRlb24ORs=@vgpu.io>
In-Reply-To: <FF7qWc06EUKtNuXR4Zg5oDfwS4JpH2HAEkxBUZKeaDXawI-32JyjfK9BGzysZ_B8UDV0SwnhY71FiQqRIdDwRxo_lJrwgf9zNmIRlb24ORs=@vgpu.io>

On Thu Dec 24, 2026 at 7:09 AM CET, Arthur Rasmusson wrote:
> Kernel governance calls for judging architecture on technical merit and
> community benefit (Documentation/process/code-of-conduct.rst,
> Documentation/process/3.Early-stage.rst), not vendor SKU boundaries.  A
> blanket refusal from an employee of the vendor enforcing that restriction
> warrants open technical review by the broader DRM, VFIO, and Nova
> maintainership.

I do not plan to engage with this any further. For the reasons below, I don=
't
think this is a good use of time.

However, since this is going in a questionable direction, I want to say a f=
ew
words from a broader kernel maintainer perspective that also goes beyond th=
e
Nova project.

There seems to be an expectation that maintainers, reviewers, contributors =
and
the broader community (have to) engage with, technically evaluate or even
eventually accept proposals or code.

Maintainers have to consider many aspects beyond pure technical evaluation.=
 For
instance, it is important to consider whether a contribution fits the statu=
s of
a project, and whether the maintainers and core contributors find a contrib=
ution
valuable enough, have the capacity to guide it, and are willing to take
responsibility for its integration and long-term maintenance.

Especially when a contribution reaches a certain size and complexity, trust
becomes increasingly important, as maintainers might not even have the capa=
city
to maintain the proposed code themselves.

The obligation to convince maintainers, contributors and the community that
something is worth spending their time on is on the contributor.

It is their responsibility to prove that they can produce something that is
considered valuable for the project and that they are capable and willing t=
o do
the necessary work to earn the trust of the maintainers and the community.

In this case, we are talking about a proposal to consider inclusion of a pr=
oject
which is neither aligned with the Nova project nor _anywhere close_ to the
standards the kernel and the Nova project expect. It is presented in what r=
eads
like an LLM-generated mail from an author who, AFAICT, has not previously
participated in the kernel community.

Considering the above, none of this is convincing in any way. And immediate=
ly
following up by questioning the integrity of maintainers and contributors -=
 who
have spent many years growing and improving the driver, the ecosystem and t=
he
kernel in general - after receiving pushback is a good way to burn trust fo=
r
good.

One of the reasons I asked Alexandre to step up as co-maintainer back then =
was
that I trust him to help steer the project towards becoming a gold-standard
upstream driver, with the upstream community's interests in mind. His NAK i=
s
entirely consistent with those goals.

Thanks,
Danilo
