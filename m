Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003686;
	b=TjmGNpZyE8hEEyYBDxEk3OvPBWGX38ub3Zzzb3Ves6XPA8l23iUF0Y6BhdH8/HS3oUhX
	 9K7I+Yrkwqef6s9OzvdPf/jjfbnCfMqJI6bjoN6x0rKmt0wKX1UrGfenwU6JolPtnuZUe
	 0W3ogvntem2gRzWnebITcC8I+fcBlLdZWhNzlWQj6RKvpdbb4betZjvNAsf/PHZM3ECHE
	 lsRHQzxRzFiwBGhUe44cFf/s1eKJ6pOkRsw8/tISVvukNamyevqoCQb3Kj1UVS3VV7O2b
	 zYT7sfD3NXdlt14NZXhT8JW2XpR6gA1WVjoh1bpsLIfMKRWJdjhvsWdSkcn9lrj9BKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003686;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yZQoD0c9TZEY1sMXZDNnzm3lyq1LBaKZ1/9C12u1EiI=;
	b=rTmCjt7PxMNhFOOKq9pEDzTLXMPA4b7vgjkdj0qsHeVj0IKrjeo/nEcX6cQfNtdcq9Up
	 2LPbcqlXhRxFIwY5rD+66RGhacXC/pUHSAzCdDafMC8Opavv6BSsT4kSvoqwMx3iH3/pU
	 xtdBWcBgXN7AjB7I6dv97bpLbkg1hurko0lA+NGSu5eRdQpcHiVEzLoJp2CwJsrlVIoB5
	 GJVHy+ckn6JG2rmS49ZF5389+c/60CH1X4LuPPEMPPt9++9LcD/4IUuaDo0jF8Mo+ayrC
	 48Rz4lzzpOmkDETG1deUDS5kqdTWe3xoXPtJvELv+Wi5r8X12da9UJuKZm1x8zx/brA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqVUFrCS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B33606A31C
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 01:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqVUFrCS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3E911F00898;
	Mon, 30 Nov 2026 01:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796003686;
	bh=yZQoD0c9TZEY1sMXZDNnzm3lyq1LBaKZ1/9C12u1EiI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kqVUFrCSaJVw0UwcmHaWYCN+sELlyOW/OhRLRFwjUjWO4ANAKl2/KUXHlfdZdaq6s
	 VMtJyOhoBS0CmXA37iLr3qix1/F4+NJSYTYjhvJf4RRYLV1zHAc1yozqvgaGnb19D7
	 oNp0qqjZCWrPXcyNfVXyJv7Ph0UibBhkL+5D9O7LvW68RqQhKDFUktf7jWfDudB689
	 1z+15YsYdVxgd0cvqMZUj0JW6sV5apkx4w8gPz6RYpb9eU0ZpVFzcTb8zZZtG5YWwG
	 sXC4ISk/uc2398uJYCC2nl+BBcP5hmwf+FheUTiUiUhWwRKKGb+vVr1Xa3vLJjfNrb
	 T7v7Eo79WnGFw==
Message-ID: <sashiko-outbox-240229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] PCI/ASPM: keep software state and hardware in
 sync
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yaxiong Tian" <tianyaxiong@kylinos.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261130014347.164678-1-tianyaxiong@kylinos.cn>
References: <20261130014347.164678-1-tianyaxiong@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 01:54:45 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130014347.1646=
78-1-tianyaxiong@kylinos.cn
