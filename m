Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409858;
	b=mteDJR77H74bkheeDoNNM6uNdOiSRKZWmuZQLxB5my/hhvoc13+cGbWmy/j2f4uNxcXv
	 f/XnevD2c7dO+lZkb4ffwNnuij7Y1PBAV1OMs9f1vS+NcQ6SMLiefZJzgHQsQenfbZW5H
	 BbFIIWGjfuxPgZHXjUxCI1/TQ5MRRhzgWPcpuMwvfe5CgDdykY01e9Q2IXlkWBvXFXSae
	 w0ao2JNKBG2pdes6XpVttwzrEyAo6VRoLS5v+JkIkWgdmV7DJcXByZ+2PaybSXNtpqm7R
	 3d3MqMra71LwsA9ver/ItzJPtOjE3vApcbVJ7VsCgs/jwAqOR+TZNRXVMhuqnWz8JRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409858;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:From:Subject:Cc:References:
	 In-Reply-To;
	bh=oeiZL8a/UN08JsRX8IyJzObjoLaVaSGKVZCbpwxXQek=;
	b=deP29pdZRIVe6m7laXb9C+5Zy28OTjHA/HMLOlEdf6X2OP39WUbnO7RY84FznYs1HkOY
	 eNiH4Jg9Dqie3foaq5BlktQrXxAmnuaf4Q9BclIQsGQen9f7NHyBWLva6UcCxOibXlq+T
	 AqFbQ4xjYbA33TWhXLWeLdjadbOQoxzQjoBoavHakZYuJTTLEakArdyklKRuTj2vRsqUA
	 eFZlWcYnFn3rKWCFaDEAEX4I9niJpHdO/Yf+ndUkoK8Hh9DmUjp9LGCmc4jOkzT3R97yA
	 elzXN9JVZMCtgJl40R6e7UPn1qiJcm8rRRpIC3StXReIYfRRr9XiPiytjFqxdDAcMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bI6I4KmD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2608606A335;
	Fri,  4 Dec 2026 18:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bI6I4KmD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26D0C1F00936;
	Fri,  4 Dec 2026 18:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796409858;
	bh=oeiZL8a/UN08JsRX8IyJzObjoLaVaSGKVZCbpwxXQek=;
	h=Date:To:From:Subject:Cc:References:In-Reply-To;
	b=bI6I4KmDcXw3A62XVLRhRnB6ghi/ppKmoqFpsPHhozRQ5vBF39SIyyXPMBGxXVYnH
	 vdLFknkUhQiXfn7s1rTQZKP68INMGYI2UsM2AN6yCm42+Sw27t14wZ4T+wwds43MyX
	 XtA/OI/jQoKYhpH6muklMniJW54DvpGFbZgWKmQNLQ+7epxf2s2GY/y7jGOAUPcbAE
	 Af5yArh1NIlFP18iG5APQgvLQhF1Wns4+79RY2MlQy7ZXeBDbEs7EkEg618DP4ais3
	 vnVKfd1M329DuBKqyojWUD/DX0Ne7hU+gV/7yCEgDRjhbCvG9De8+RwNP5qlTDzuMC
	 9lR5QsSa0DGvA==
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
Date: Fri, 04 Dec 2026 19:44:07 +0100
Message-Id: <DNC6571ZT5GE.3D620E6K1XA57@kernel.org>
To: "Alok Kumar" <alkumar@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v6 10/34] gpu: nova-core: mm: borrow BarUser for
 temporary BAR1 access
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
References: <cover.1796191007.git.alkumar@nvidia.com>
 <2f385cfe3a2188184c2a5434677258aec394ca36.1796191007.git.alkumar@nvidia.com>
In-Reply-To: <2f385cfe3a2188184c2a5434677258aec394ca36.1796191007.git.alkumar@nvidia.com>

On Wed Dec 2, 2026 at 9:28 AM CET, Alok Kumar wrote:
> @@ -85,14 +85,14 @@ pub(crate) fn map(
>  /// Access object for a mapped BAR1 region.
>  ///
>  /// Borrows the [`BarUser`] managing the mapping for the lifetime of the=
 access object.
> -pub(crate) struct BarUserAccess<'a> {
> -    bar_user: &'a BarUser<'a>,
> +pub(crate) struct BarUserAccess<'access, 'gpu> {
> +    bar_user: &'access BarUser<'gpu>,
>      /// Cleared only after PTE invalidation and its TLB flush succeed.
>      mapped: Option<MappedRange>,
>  }

BarUser is covariant in its lifetime, so this can coerce to
&'access BarUser<'access>. So this should just remain BarUserAccess<'a>.
