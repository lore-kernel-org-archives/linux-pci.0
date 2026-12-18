Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610550;
	b=XwVgXyQS5ps9EHJeKni/4CgAGzBndBknJSVhE0o8h8jdNu8AbFMLtvuExdBUQWSB8wwm
	 FI14U0cfn8W/G5NRDpPVIJfKbgkHu81Ib9p9RKX4wAdaMPu6afxrbgywYHMre5kCAokx3
	 YiYimIhVMHsZCctvGawCIHo3q9+IeYZ+jbzzj/IZj7DLjgE8TKkZWDAopaCYRnkx4mHsg
	 w3BizXh33kvLk/PRuYeYQ67lHYbLHbmfHZu3nGcTZQOyrIsoDjNsIBqiRRhZ88/HtVsYX
	 7T+7+ERei9xbdRoJgHi+0XOaB+nQ4kY8yksVgUk7CxQiNDhJquUPomK9q5lPaBpBTpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610550;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TeANf9OxuPu3ibcA/p3CHrFp7jxhUvNgKcvoHUsOmOo=;
	b=tnWViVOZ4AXIuFsj/7FZINGslG0McPWeN2u34VYScpY2K95P3bcEm4MLg4unJJEaQYw3
	 jHCl20t+AkeGhAn6SUQxZwtYImbVpRcupCYXc6doCv7b9j/VHLvb6BZaJsLC0++nsU+WB
	 bQyDtk16RxhDrlp9JNtQornH9LmHBXzlNXYjb3d2R5rG3O/alK0D0Oou1s0EzQDZODjez
	 +q1O9sIXFsnIdx7Fk2NKTQ5y6WCBrswre/FAlgp6aG7WeqezzsksYtqlK9iJuOVYt7GcW
	 5KCcw5IfHp33wuZVBUQ4hU5uXxutqAn+HfJG44FAmGJWR8iI7UqGEL39A0KMVAc0+BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AduXplNa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB1D606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 16:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AduXplNa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B363F1F000DB;
	Fri, 18 Dec 2026 16:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610549;
	bh=TeANf9OxuPu3ibcA/p3CHrFp7jxhUvNgKcvoHUsOmOo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AduXplNaMMtGkVMJz/iaNh9Z09uv2mJIAfr8QZhNbk6RQbY4v5A3Fx70kgvhgEHED
	 rA3BHLpYfdcssc4xjFxLRtP86vNmCHJ9Ug6Om0EAUJZrbZPNAmmKZnICDsEnhaFvON
	 fu4BMysjZMgITQwYM9x1VnsUK9fYUnCX/at2TlNu+DVtkoE5u1GsgPfSFoylZamSEU
	 u364fnHvEiLR+ODW6LI4/1viCeLdwkeF0Vu+Gd7LUc3GVsIh8DaNf2ZX/UO7348zvH
	 jSVVxgYnhXKSiaPkUo8at3zfUHsA/qV7+0mFc2YXwENGLO7HQtERP5LkbXvtoTDMZb
	 wEWK4EdCl1spw==
Message-ID: <sashiko-outbox-278159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: of_property: Remove dead IORESOURCE_MEM_64
 check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hans Zhang" <18255117159@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218161031.32648-1-18255117159@163.com>
References: <20261218161031.32648-1-18255117159@163.com>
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
Date: Fri, 18 Dec 2026 16:15:49 +0000

> resource_type() returns res->flags & IORESOURCE_TYPE_BITS (0x1f00),
> which cannot contain IORESOURCE_MEM_64 (0x00100000), so
> resource_type(res) & IORESOURCE_MEM_64 is always false.  Its negation,
> the second operand of the &&, is therefore always true and never
> filters out a resource, making it dead code.
>=20
> IORESOURCE_MEM_64 is a modifier flag set together with IORESOURCE_MEM,
> so a 64-bit memory resource already matches the IORESOURCE_MEM check.
> The first condition alone selects every memory range, so removing the
> dead condition does not change behavior.
>=20
> Signed-off-by: Hans Zhang <18255117159@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218161031.3264=
8-1-18255117159@163.com?part=3D1
