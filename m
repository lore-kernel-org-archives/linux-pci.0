Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308121;
	b=haQ5WM93mSOy0Ou4vTvINcsP30wvUFPyoUHpXMF97LRHhdCsimMvFmGDfGI/2jWCx5i9
	 fxOBgNJ+C9Fc7AAnYnm1PnXfwGoaVILx/IjkG0MTTT8aXrf/4ie2Tq+tm7HPqY+FryZ/H
	 OfNijuZ3fb45q/08H9oiTqve8q7X6v+XioAD2mNmtNt5N2V2WxwhQevgvnzw9dTQ1CBX1
	 XmCbTwz2HB33dXt3ygjZugSlbwpc99N2R2BqwbbPDlMYvhqdCqxUHn5TwOR6QZPozqelJ
	 WPHMDD82DZ51OuoufLiGVi+d20oe/CrCFVnQ96UXFgsav/Z86m+EW2mdgYgzhis9dHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308121;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VngrOPeq7QH07WO6bwZlSFOOPSgoc6unfw/Zp0ZN7fA=;
	b=r28GGqSl9t11jTSOYEhyFJyayexJIOwi0NbUpLmhsyiJM6oKtPM0tbRQqHTmvM6TKLCy
	 QZeaDWmTCwAz18IrDzzze78hh7gUMEQomRDiPzFlZON6Nv13zlMrqvR6b6Nw2fPYI8lKk
	 MM1OTeT+Jxt5k7vWpQC87Gn31LykakDecxkM9oR00KdpuIP5JVKs+MuupuzQ1dmYoc7OO
	 WS+RrCZkfEq0IcE68FEDmAXXpSuGO0Wm5igNB0BiL/Usb+9Ne8Gb8B/pnI90x+2WQqbDu
	 mHMsfPTl3xcd9RaOCWfcU9BQPmAvZTrsTxn+xf3iMSBggP1G/kvfG6Z2c9bDM+i4cFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHVp3Xdx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31E3606A335
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 14:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHVp3Xdx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D0641F00939;
	Thu,  3 Dec 2026 14:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308121;
	bh=VngrOPeq7QH07WO6bwZlSFOOPSgoc6unfw/Zp0ZN7fA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LHVp3XdxiIt+G4VGe7lP/CXAEyVBCgTc1fcq8kw/1EGAZtVYN18dDeFD3Ke1eD1lB
	 buDXlNeiZyasQdf8tob459m1dhcK3zzlx9/ybSchBJAl12tXMAAnZe6JpI+Ob4tH/u
	 u4H278PpvBqNfFfwIJgnKA274cbyMDVB8Bcg0lreBk+0Qt2rkhCjoUdSDcU0Geb+pa
	 hg3dyxi6HALtTOsJbJf561nXa641CaGi54CWncStwxkiCoP7/8A/CtbFoaYcAZq3bB
	 bG76bPsDW8U3gZTzftBosTPp+1xNgp9GDpo6VKx91++YLlsT+uDPlkJ44JHgREDuG9
	 zv/oD+Y57Zz0A==
Message-ID: <sashiko-outbox-247967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 00/22] ACPI: APEI: share GHES CPER helpers and add DT
 FFH provider
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ahmed Tiba" <ahmed.tiba@arm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 14:28:40 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 22-patch series:

- Patches 1-3, 6, 8-10, 14-16, and 21: no issues found.
- Patch 4 ("ACPI: APEI: GHES: drain deferred work before freeing..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 5 ("ACPI: APEI: GHES: apply read-acknowledge masks directly"): 2
  potential issues (1 Medium, 1 Low)
- Patch 7 ("ACPI: APEI: GHES: free an estatus cache entry when n..."): 1
  potential issue (1 Low)
- Patch 11 ("ACPI: APEI: GHES: reset FRU metadata for each CPER s..."):
  1 potential issue (1 Low)
- Patch 12 ("efi/cper: validate the remaining length before readi..."):
  1 potential issue (1 Low)
- Patch 13 ("ACPI: APEI: GHES: share macros via a private header"): 1
  potential issue (1 Low)
- Patch 17 ("ACPI: APEI: GHES: move vendor record helpers"): 1 potential
  issue (1 Low)
- Patch 18 ("ACPI: APEI: GHES: move CXL CPER helpers"): 1 potential
  issue (1 Low)
- Patch 19 ("ACPI: APEI: introduce GHES CPER helper configuration"): 3
  potential issues (2 Medium, 1 Low)
- Patch 20 ("ACPI: APEI: share GHES CPER helpers"): 4 potential issues
  (2 Medium, 2 Low)
- Patch 22 ("RAS: add firmware-first CPER provider"): 8 potential issues
  (1 High, 4 Medium, 3 Low)

Detailed reviews have been sent as separate replies to patches 4, 5, 7,
11-13, 17-20, and 22.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-topics-ahm=
tib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com
