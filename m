Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564330;
	b=kjtWmInHbsGkpRod86xKGsUXxc3K6zFaZrzkqjngCmF3XDjG3vHkUnPcyjb/PaotSzx/
	 MO9eVPN64DPcXamzTKGn3TJ74XmQ0gGL/STDaC4eJn3LuHjT/PFTKUwvuzxsek2cU+IlA
	 xu4+g0PuKhd+/ovCBpYSJEPpEDX/HBPqyQcH4ddbXwJhsggRZ64hYxAuywRzolaFWs8Gt
	 5+XYA7raUcxB++4m/5tSfXN29kXmzr1edHyESOiMuT2/04u85GlXL80a04EE825we67xg
	 N+ZWqCc4TNGMLntnpDSBXNVPiAftJrNUIicl6KaG/NCjk3P481qUToiF+LBwdhyyg/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564330;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ii8IjF2ugSrFb+vhkgRtVCzMvSM3vy7Heg3WoKE62KM=;
	b=4RHxxYPZEGHSU7SH9yOiHBqLteeHRCh2/WZAlX08o/J53cSf/ECYfApIF/vGpRXCCKmS
	 HtUGBNksxEYHAjvEYCe4nCwisVWL6LhpsTn9NBZ8UQ+szcRJq0VgDKxuRnEARbV1Bs+36
	 ETbP2ByYdoP89Zw2NLCNdn2cbXnwpLwFfd0Xv3DHfWRhssJ+sssBw6UA6Ycdb6eIRxhaK
	 5KOBX3xnrlIC/mXOCcBy4c8wyA3bIPwgWL2FNobnFjOD7FWiMJlpQKC+VbDWjurMUZugm
	 h+LA+xazkKHgH/2/fiwu7wQfKbZf8Ka8WsbgEb4YUzsd+kaxqGXHYxL/0K/zqmQPZ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ki1StZUW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02642606A31D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 03:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ki1StZUW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7099F1F000D9;
	Fri, 18 Dec 2026 03:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797564329;
	bh=Ii8IjF2ugSrFb+vhkgRtVCzMvSM3vy7Heg3WoKE62KM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ki1StZUWYJ6cRtAuRaQAOyFzZh2VKck8YzRr39sv37k7LF1UulB03ghXoiAOTC4tA
	 w2/fb/av7LANIo9azVKFbiGycwNDXwzkco9q3x2bkPuaoYQ4e51SoTDeHLaPgXnOl8
	 rd/ld7zSlS8ZMv1NpunmKQ/AHX/p7XCtBpTBsknZa1qKnS43IKFm8LVPQgyrR/wN4m
	 86Yx499KAy1G+GS1ZfU3oLjQzc2KRDHn2jh16DW2OKLVkdOZh/qQD+wJsvT+thbISU
	 ND4FlRvOud/I5e08LsMUzEIG6Hb/UGXY+6x5WC+wR86QxZsjBBhSyz9VrybJZK01+b
	 OLpPxEZ3avf7w==
Message-ID: <sashiko-outbox-276650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] PCI: mediatek-gen3: Fix link training delay and
 clarify DT speed handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yanghan Ye" <yyh94306@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218031834.2719139-1-yyh94306@gmail.com>
References: <20261218031834.2719139-1-yyh94306@gmail.com>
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
Date: Fri, 18 Dec 2026 03:25:29 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218031834.2719=
139-1-yyh94306@gmail.com
