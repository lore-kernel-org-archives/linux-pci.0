Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270338;
	b=QLewbfhmeBvpC+PsXxUGFQjIk/0ge9wr6pYEbQNPjoV1PrThxr6F30MScF0aYqM/xByQ
	 HEEFtC0At9HLaA3SckG+7HOQ2JqQVh4eQyTdxMONQqPULsnfwo2KO/75mVhe1jVHsPFiF
	 IYtiGB7lxnB5iKXmt01mtXd8ifFjj5Cy/uBZPQsEG/w6LgHqvyY/IyUixZb5tZ0A/ONS+
	 YvPLaNSeVtwi/ziui0ALj3POSV1f7654vQfqiy/X6eUZT75txQ749g+eCTFAGl6n00J2r
	 v8UOlkASBisyqqeXsS83WWyzy1cG0CTwU4epYGzT8RahBkNNUyhIPCzvbkebBCgnxCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270338;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Xv1NCpHuvdipWNiKz/PU6PaKvweH0rolMih6otAzato=;
	b=wK+tcm6oXywFIZdKARdswHYG8L0v1fx7Qjqp6XeGJPqg+PfYjGSWSJNphkB+ykSLAe5i
	 CT85z+8ZkVKITW2uRIVnflDfDc4bj4M6HfOL7sELHi8SUEqvsOYtyNFVbNITJwXddKfPX
	 94dibMs+93YtXWNdnHOk/ul9+X4yrC9GQHpVXrHa0T8wHxrAD2rNxtM6vvPk2A15idYvL
	 GRTtNQf0Q5mxAiIC4Br9pdj8fqqQPESSUB2o6VASz39gpzBsnVY6eWDPAtlolncj8+U5+
	 RGCqmbp7hTqeG+72XTvHITPYam2R+cC/xiXe/1vixEJMH1LymjtStIZCt4QQsV6UjRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bmr1ItFh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D679606A32F
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 03:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bmr1ItFh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABCB81F000C1;
	Thu,  3 Dec 2026 03:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796270337;
	bh=Xv1NCpHuvdipWNiKz/PU6PaKvweH0rolMih6otAzato=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bmr1ItFhfuq3kCiqTIRUa/3ry/H5Wtd6zYK1fAho2As0fz8CeKkiZAxLdyruD46ut
	 Y3jb11iTtcZns0dKtubNWRNm523xDbGYa4qIGqf9NAoR58xjlSqJMEnRbPZxXxXVQR
	 3Wz2ZSkKdX5JBpPn3sqXJ/Zgitvq9YVhisIua+gzh5aEE/WUMY1aa+Cch0eaNfDzUE
	 kka6DKgL9BsI/eGHWfiacnRSXUX/OH/2TRTp4zgqbvAI4pUsjg3U2hc12IJrEEKJN2
	 E6/qvw3Fa0BsvekPiCxI1SIPxPhsPrB8upI22DuajywhtFGNJl8GCsRypd82pXCocx
	 LzP+XbFUvzCQQ==
Message-ID: <sashiko-outbox-247132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: mobiveil: fix device node leak in
 ls_g4_pcie_probe()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuwei Chen" <2522445001@qq.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <tencent_ACBAB383CAF35D4851FC14E0EA5BB7649208@qq.com>
References: <tencent_ACBAB383CAF35D4851FC14E0EA5BB7649208@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 03:58:57 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> ls_g4_pcie_probe() calls of_parse_phandle() on "msi-parent" and uses
> the result only as a NULL check. The node itself is discarded, so every
> successful lookup leaks the reference.
>=20
> Drop it after the check.
>=20
> Fixes: d29ad70a813b ("PCI: mobiveil: Add PCIe Gen4 RC driver for Layersca=
pe SoCs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuwei Chen <2522445001@qq.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_ACBAB383CAF=
35D4851FC14E0EA5BB7649208@qq.com?part=3D1
