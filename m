Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766823;
	b=BMxlivwxSLkWsp52AhCnurKFtw+QckpWfDpZ2gJaCLw7vaaIOz3iXbmjTYuidUkBnffM
	 TTvoP15vpPQ03WO4H1yjGoV5J+2Rn6r54s/bQujyk7hKMon53Gh/9XbxSVOdmOPMwLVuu
	 w0T4ZnUr2Ffab0enTHt8ihVR+QzKR1SgnUpqX0dq3SFpvNfVhHI6jpjO1CudKMeEl/cRq
	 iPMaY2+ta5mGgif1hKFjEiUPBGS38HSfKSnnuOSHQ8cHAEsP0mRBHHlEsnOj1BJ8cUA8Y
	 u9SaaptFnI7mnZwJIof8ccDu04Zu4AvLGptPt+dRgzyMD9NLC9gzmgLpu5nwsPRAm/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766823;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bkygfn9oi8RwkMn6RdfmS4Lcwd1Hx+gQ8Iv60at7+xc=;
	b=ZaQZrZvajKEoFtEbZViL5urE9rSEXnCDhLQHlTk6DYUgwpm3rbcK8ELAzzkyke4dI2UZ
	 JBl3VzYynQGlxMcUbfI66vPbpyR07e2sZrzl164kVX/iO5jF2/FbcvbtdkKCBgtPkWztO
	 2XuxhR2s7Fr/fXCd+TkFxyFFLE5gNJrOpdeiI68ZPoS6k0w1xxWOhGZ9SUtL4oHxQ1nGQ
	 sZIk9n0jd5sYQAsrvUPt1ti8e6itYknxK1YD/jhwogjzDgO1eL6HRRZ/QD4eVcUqAQhyw
	 0q8OJW4M7cf1jvySl/u7qpz/lEgJopzLqDEDVPyE9IJq7pEsh9d2SOv0gb+OKP10FlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0pnH1oc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A326606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 21:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0pnH1oc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B10241F00936;
	Tue,  8 Dec 2026 21:53:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766822;
	bh=bkygfn9oi8RwkMn6RdfmS4Lcwd1Hx+gQ8Iv60at7+xc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=l0pnH1ocYBpALQpX+at7yOkE7IwkZ5XesYLXOlQcjYx4UdZGXQAtGtonu1ZIGwhm6
	 V8gZVC+cJ+pWCkKje2jtR1AR+xmOmQ8kwLaQM27D7yPqBTr0LSPtghUSc2fuO2A1ZS
	 6FIRNzZcFvZNGX+yWgtQinmZFBKhlbuP+hPC0GoQnyh4AmA+huQA7TxMzIpw8rPSUL
	 UCjEDcg/JWqNNKAc0RrrbwmRfNuyu6XparqZFAIS/SLY386mMHu7PyazdYemGJtM1f
	 kWz7LGzM7b39xjGNVl+Lyl4aX39qPUk+x9wf0r5HSaox7o1/BYINqKTeNsY4xjjBB8
	 qPXvReWsPAH/w==
Message-ID: <sashiko-outbox-257567@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: Avoid bridge D3 on Qualcomm SC8280XP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Robinson" <alex@ironrobin.net>, linux-pci@vger.kernel.org
In-Reply-To: <20261208213516.3216-2-alex@ironrobin.net>
References: <20261208213516.3216-1-alex@ironrobin.net>
 <20261208213516.3216-2-alex@ironrobin.net>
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
Date: Tue, 08 Dec 2026 21:53:42 +0000

> Since commit d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable
> Root Ports on non-x86 platforms"), suspend entry crashes on Qualcomm
> SC8280XP systems when a Root Port enters D3.
>=20
> Keep PCI bridges in D0 on SC8280XP until the controller-specific issue
> is understood and fixed.
>=20
> Fixes: d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable Root Ports=
 on non-x86 platforms")
> Signed-off-by: Alex Robinson <alex@ironrobin.net>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208213516.3216=
-1-alex@ironrobin.net?part=3D1
