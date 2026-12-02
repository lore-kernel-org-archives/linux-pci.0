Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179710;
	b=RauOAmszVttLjnzoiLiiFu8ZTG4StHwaMy++SCMv1yKaKBDBLrwU+UJ0Ih5pm2rZd+4C
	 WEhJ/9vdJLr/YjF1QUH1FCYa2UoT7Dp3ltp3vLwcSXIwz/RLNpqpsLf6rlclPt0JqzMr2
	 ym0s5ev/e8F6ZxiYH85QPeigwylKBmcZYRnCEIIUGZC5jQZ2d5VafnmGQmt4gkdfY5bIC
	 xDp3UZ6q0oDD9aIkx7q4qA2DM3JulhJJMCH8yMUk8k3C8S2XMaV3PUHkcdFBGLVyNwBFo
	 sV76pcGVxmTbUFeUhb8DTbOqFIip/wNInjQjlggLSfKDWRSaIhMAQDU/8X2w0Cg4W9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sdaBOwn52S1t4cpVErhtLRjq5hEn6c+ooNX25FQ8iqs=;
	b=0N+nMq3MiUtpUjDOKpQ0+x/7wlQhvKI8o38T+dT3BTVmJsTaEDZ5FqOvOwBKjFIwlQ3i
	 67a3t5zPhGYHqhrAn6fl7/AT9NmOOD9GpYzHKDLuSF3u5yXu9OLV5LDtMFmthIjcydFmZ
	 fv5pmq/39MIaWiYltSH2f67AMil8yvdUipvfAVuxmF6kuFBv9jIzjcb64iVMHlRVG0wDT
	 bNf8Q6Kdu31kJuR5OGDFB09enSevjBWYNdWY51aD7f2+CY5fl7mrEezutC/HG2E44/HVY
	 yUf0sZ8XMwptFc8R5xp158srrpKSe0SDFogPSmgaurbVPxU1FglYwCofhPBTvg8TpqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5QvBY7Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3934606A338
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 02:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5QvBY7Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60E521F000C1;
	Wed,  2 Dec 2026 02:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796179710;
	bh=sdaBOwn52S1t4cpVErhtLRjq5hEn6c+ooNX25FQ8iqs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W5QvBY7Yeed/QPMuvaXUV5a+6N2EBl6iamROjBIniQBmZvCdv000tMvcL3czuLjQ8
	 bW9Bf8xP5sBl3bi8vBe6Ntuy9Xhe4lH/e8TbfWIlj143czCP/NwnZlDcAK9le/A+Tv
	 ray78dSd9+TF+O2Kxl7kUPAtC4HhUPU+V/KHFT7iaRGCvECCBhjErMjceQBeRCStQB
	 bdD9FhV3wTEqd8n1B2uDmv40MCEv6xm/3QvbUiL3gdcepM+acxj6+2aYkIyZqqutBT
	 2C0errB61kc+7ckkTOB0+ikA22PPnOJxa0JSo5BAz+toQ+atLoNUsWTVxCj7E4Xb3E
	 7angkRYOcqhhw==
Message-ID: <sashiko-outbox-244721@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: ibmphp: Free the EBDA controller table descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoxiang Li" <haoxiang_li2024@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261202024546.3928930-1-haoxiang_li2024@163.com>
References: <20261202024546.3928930-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 02:48:30 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> ibmphp_access_ebda() allocates a controller table descriptor that
> is retained for the controller count during driver operation.
> However, neither the initialization failure path nor the module
> exit path frees the descriptor.
>=20
> Free the descriptor in ibmphp_free_ebda_hpc_queue(), which is
> called on both initialization failure and module exit.
>=20
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202024546.3928=
930-1-haoxiang_li2024@163.com?part=3D1
