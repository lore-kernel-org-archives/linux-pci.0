Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656010;
	b=fjmKPvMd1WX+cnv05krE0BXiryLO7b/cQXJbnrpnL9TH9aaBVFcgdsv4w9QRtG2ClxsS
	 oEzGPEBsjGAO/vIKNA2bifyf53cLxMu1KvhoxNWarfledzFIojK8WSExWWSOK+V5kf02I
	 CebjvnechGWs5ujQkcVvDgbryZMJRPiMlIfaHY4aN6mFTYXB4vBiEp5qyaWdeKPweDif3
	 +RMiCv3McRs9nQUdpouDj5KLDqb36hpQ6Uo+W0DWXumSIPnM2hvyGcqDs5M2bLavvvqDv
	 EKhdPYEmoRBnTknoJulIQ3iwn5Q+FyN7hXRsSuffcxhyI3Jcri6devhp1wuPN+qQzUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656010;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:From:Subject:Cc:References:
	 In-Reply-To;
	bh=Sx1pbEZCqAF9l65up0quDyk1kXjZImjx4JSudUuxZ3M=;
	b=iGzcF8JeYmUOMFVHq5xPiHL4wBhQQ50ps67h4ozD2hlyXVctdFsle6C6g9UOGzY79Z/4
	 kvd3qxw4B8hczxOQhSA3fK++YvDYngg5z5kCo30r29W8AQFLD224mpltnAxRzxn/eeQKV
	 uvWcZ1Lju3vcflN/uFjnNQOrnrEQe0ZXoNipdHY/vp1HNmSHzK93c7BQI/yBW24JUinS+
	 ZkXHZy/n62l2rVGWeYAioc3ykiEHuJILmbu6BenI1M6vNnEZT86lxM1nhjFa2jVquETWI
	 g1EbffQCde60OK4XmnT8XlO635u6jXFxkMHZ9E0OtadEKsYTKL2FmbtG4MFI7iPWRyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE8dLH54;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE6C606A69A;
	Mon,  7 Dec 2026 15:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE8dLH54
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60F951F00936;
	Mon,  7 Dec 2026 15:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656010;
	bh=Sx1pbEZCqAF9l65up0quDyk1kXjZImjx4JSudUuxZ3M=;
	h=Date:To:From:Subject:Cc:References:In-Reply-To;
	b=kE8dLH54ksJGlOm0gBXx2S2vDX+GZaMv2vD5JZjKzQ6BIYXfRj3KVymBMHG6KzRiU
	 cFmAV5PUMSPOf/d6FyATDHENXXVWV4oxKOwlutWg5w2WK7T97UswUg1J8BwRsER7Jm
	 HXNv0pkxvbHEgsriNioLP6e9zDmHA6hWlhItAJFPTsqwAGip/70+Oxv1Ca49KsWKSJ
	 NKCR3lwOxAPwdSwgy43AIEo7/sAu8zxiVgHSZNKXdLPJpzSzSza6RZgI9kzbSNL8js
	 fBpRblDxNsC+/NDbfrx+oB2sfaFwQmgIFCmgtmHK6yhGzgNt/92DJBBC6bOrAylMTg
	 nyjoNKX8Izwwg==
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
Date: Mon, 07 Dec 2026 16:06:39 +0100
Message-Id: <DNELEBZO8R21.306J0YBXJKI2G@kernel.org>
To: "Simon Song" <xinmengs@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v5 1/4] rust: uaccess: support bounded forward buffer
 traversal
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-2-xinmengs@nvidia.com>
In-Reply-To: <20261204041727.4021092-2-xinmengs@nvidia.com>

On Fri Dec 4, 2026 at 5:17 AM CET, Simon Song wrote:
> VFIO PCI drivers need to bound user-buffer transfers delegated to C
> and traverse device-specific fields without fetching preceding bytes.
> UserSlice should cover that use without a separate VFIO buffer type.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Reviewed-by: Danilo Krummrich <dakr@kernel.org>
