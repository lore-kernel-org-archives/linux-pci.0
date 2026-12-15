Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344766;
	b=2Oq6ZSpxN8KO+rwRntJwu2zWsTyxb0RXyiMUaXe0dS2Yg/FFdohdSMOWlwQ1odjqkYUX
	 U9PxceErPnMb7mpTW6iGYk+I3wCsh+a1yEdtiXpoN14hUHS2nYcvi+87giiOVDLl2S9Ux
	 spsNBnGGmW8l6Qky+YrbJyfHMD5WGtjzfR8nsdb7fgsgnwxXLW69xT92GqAROBAn1Y9xm
	 pz0y5EIQY2uYOqLJBr66mBPpRVBWy03CJ8jEEd7WpPqqbCPdr7mxVA+FlCIW51WL4RrPl
	 29usxGKVnjO4gQZ+IrurgL7t+NLFJZ1ekhLn1eFsEEaOVcjnDtwoLbquSLVPpbeP6Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344766;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RYcv7R50k0+nOuYPaliHdD3GSwb4jui9fKgVgUrgiRA=;
	b=4DWALFGoR8WX5MVQvz2ilOUQvn/flJ9MPhpbSAspo19db35Jx+wWSdr9xtjmPMRxciXT
	 yhGub+APQiQvJaWcqP0nLx2Ow91NrlxQnr05G10orh+S0L57DlNACBAESmhNB8nDEXeTy
	 aaG90KboHPycYoCC0g7udFc7bSv99cy46gbnE9G6xexAYa68eQtigbkPix+dmza5N8AJ6
	 Gd8Hcy7S1jeJvWPAK8fl5JDSvsFccpkacPgfBVxvpaGA3l788uM1hr39shCFiXP9W0LSD
	 Y8OlUx4DvxRuFCZMvHxx5zTeHRMJ/C0A0KlyVCeB6Bz9ZBT+gn4rWunThY6DR6hbO+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YO1CP19E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0641F606A31D
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 14:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YO1CP19E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1A0B1F00936;
	Tue, 15 Dec 2026 14:26:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344765;
	bh=RYcv7R50k0+nOuYPaliHdD3GSwb4jui9fKgVgUrgiRA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YO1CP19EHGRI4pgF9WC8mj/9fEKnbFETF1gTuAE0LABT8pOGIp/QXZa7kuyyMvZbx
	 YYe0b8w04MVBxDjRgEdyNS8o41Wvu7z5Bbk2W3uoCOayryGdBGh9Zvs6RNHaFf+Xr7
	 vpY7DTf3A6ZT7yZbGCPrfmwqd7ecvATgDqSnxb5KKcgb/9BYxQR8220RibgP7ixqXi
	 zKpmZxPmHclJcB+GjP0gqm8beT9jVrncInpf7XMS/k5O2eMV1p4Pu7aTqUVujFRn6h
	 /me0VueGioi/X9afzDq/Xa6o6YQ2oawCUEwNm8D9lOPsIwkGFS0mbFS552vGl+BcCw
	 Ldnt+DvO3vxfw==
Message-ID: <sashiko-outbox-270802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 0/2] ACPI/PCI/platform/surface: Fix incorrect
 acpi_bus_scan/trim() usage
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: "Linux PCI" <linux-pci@vger.kernel.org>
In-Reply-To: <23346337.EfDdHjke4D@rafael.j.wysocki>
References: <23346337.EfDdHjke4D@rafael.j.wysocki>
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
Date: Tue, 15 Dec 2026 14:26:05 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("platform/surface: surface3-wmi: Do not call acpi_bus..."): 3
  potential issues (2 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/23346337.EfDdHjke4D=
@rafael.j.wysocki
