Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303509;
	b=0XFrJuYJer3OxMF7dPC2a8fUtp0IMZK+i5WsezB42BodyHG56f4m5nZVu3ikd9J+soKY
	 XoYhAMJiM98vm8PmsSw9+umi6sXmVgCz/8t0ha6eiP3H/YjBgSTl554jrGSg/v1hc7zy0
	 1QsbZCh470lPnS50JQiwVRsB2f2vcqlebreWRemRn6Zfdh7ReQZxvoIyDqgh+0AnqEnZf
	 re0AFaw0RkUuXCkeK3E4xkcfB9GaL9wL7FpgUZj+ER663zm/kHfabZNMQ/A8WTvnec3+b
	 3teMNONc2pScN705bCiLoCBQn0UtbQs35TygnKrFrinWP44qj0oIOiVTDtWZ9Ab99eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303509;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bWmy11+KOB8uEmpTXX5sTX1g4CCO6S5vzIRkKMs1lwg=;
	b=cWQaOs302VO7PwYTEAMhkkeL2AZQe8XBjdRMWDYfJZjkKb9GK1zSX5p/bNY0Sp51qVPg
	 T4FLIjBBRV9XP5Huuy4x95GudVoj4ESgHZNFU0Jx4tr3ib0Qo7eudtSTsIjsB7FiJX0pB
	 8DKQetjyl0Xu1YJPwAhGmFtnMplc2r86yzRYkbdadNp1m/PEaYniT+WFe5afTRYPMW9oT
	 TJuSiN9kZiZ3qvMAkACWUTIPoFDzLHY51GSg3PWGAO8ophsh8JCNQkh8q62FlCnIn0+Ow
	 yPgFOfCPeCXcnP1XZecz8X9a4ceq9eruBaXOSDaUg6zEPJ/J/bvL9WrNiyQVedLK3dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yv22a8si;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9FEC606A332
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 13:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yv22a8si
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DEEE1F00896;
	Thu,  3 Dec 2026 13:11:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796303509;
	bh=bWmy11+KOB8uEmpTXX5sTX1g4CCO6S5vzIRkKMs1lwg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yv22a8sio57inzTI0TTxkNutcCwO/2awREouTH4w8xnK3qx0ZS11UdCIlcS8xC+Se
	 DDqySC/eeYtrXwfHu33bIsKAMb2kX6a9LBQnbz3PG6rBKeMixNsSjMs1YaOUvVADpo
	 N3/c3C78oW8QpS2GxkJFKO0hzE3a+SLeXAWT9pwmHt7LSyEeS5F9whUEzgd6+upsg4
	 7vwPvuYlEaTpgPtgKpw9/idCtn/gEtRinB/koJNwyNuXX/jOfhj+n1EUbvFp2AJ1lL
	 V6A7VoVpqahGd6TNmE7Zj+2RMcyy5gvQlV2I5AMfVSXvVaeMvtjFQbpi+ktllyMeje
	 /ITUQ7XOt/hEw==
Message-ID: <sashiko-outbox-247830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] PCI: Improve devres documentation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Philipp Stanner" <phasta@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261203125328.2421736-3-phasta@kernel.org>
References: <20261203125328.2421736-3-phasta@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 13:11:49 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("PCI: Deprecate public devres reversal functions"): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203125328.2421=
736-3-phasta@kernel.org
