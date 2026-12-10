Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860947;
	b=cZQ7pt1Ho8TwUsrHVxs9AvQidpPV9oJo+gqAumvldUGpPMBTZb+fCX8WvLY3Vf8n/wS2
	 f/XHLXfGCLawI72FhtLJRnr62u1bb/TFPlGLjjQ+b9cEqYOMjBTizjqWNqE0o3/N624th
	 sXnZVbEz8JMAvl41pzmQ8xMKvXSUHoycgFytifAFm7Nagzm/jnc1kSq3Si3onR1Ay46ED
	 m6AsWqqAHFBwSOkcCgtEXrmBFk6gIhB2lndOzUwSEj1F1EA4TxxdkJJVpwDXmp3r8knv2
	 JOhXLY3UHy1qhmWSJep5KBI9lZua4/t2NNNG/z4a31AwoHhT47EGvEEmj2cGkUplVeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860947;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RHNvUrEHvdoep32D7scl0MDY0t2CnanubbS/rBSEqVw=;
	b=tyA4BNxKwItnJpcb1Ktt5AriGqaGJQxW7ydPEC5PvbACqCjUC4kCo4pFTgx2+Kq+mh1r
	 cXQvNP3gIwNiN7Lx/N2Yr5MypqL4fLg19avv6i6cqH6cEEeFfS0MXjtLQ2Keh4AzczN5Y
	 tb4YbmLSUhwcDaP9z8Rt8unAm2tLKizgx5A5VBWRb5YdxmLZRSzVmiZCZ8GbL4G8TFSfR
	 08Uo9CKgs2iQ6UngK6J281dTO06+CQVhWWMaibkK4Lit/PyF0TeJ2Zz0O2ISzsF5renjo
	 MIoayo+jUmGSisfOmYzUS4DPp/4kBnOyNympSkJNlomQ49NJ8QMj1sHmxkT3rkKX6qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+WYjniq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457C0606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 00:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+WYjniq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97F61F0092B;
	Thu, 10 Dec 2026 00:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796860946;
	bh=RHNvUrEHvdoep32D7scl0MDY0t2CnanubbS/rBSEqVw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=U+WYjniqylZvjmv9o/IC7wxpTXHOD6LoJSCznQJY/o58nYIKdiw1GBhdgzFnRjMxl
	 g4c61qHpDniZJZxdqX/n+j+8gr1EJreBNPbIktdDLv47S/2q0oQ6xoaX/w2jMa6BDi
	 NuD419vlIxVwJiS3tCTKFMr7Cn2gXnV4G9lkSPSWWSY3bCoG5XUvonwYlX5UHZnfAH
	 uZnRlUd9AcONQMDpwFxXQ3iUur/7V0sRKJvSq1kiHf77yLxDxF/+TF7CEwasFl3uW/
	 z6irWb69AW0Hu1pxGZISR/RuF4iqp8WpMrrJQ6czhZ93f7X42H7nkqRN5V8InvFlNB
	 0F+mW4tRoNxYA==
Message-ID: <sashiko-outbox-259883@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] PCI: Restore resource when firmware address is
 outside bridge windows
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261209235848.2707-1-ilpo.jarvinen@linux.intel.com>
References: <20261209235848.2707-1-ilpo.jarvinen@linux.intel.com>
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
Date: Thu, 10 Dec 2026 00:02:26 +0000

> pci_revert_fw_address() moves the resource to the firmware address and
> clears IORESOURCE_UNSET before looking for a parent resource. When the
> device is behind a bridge and no bridge window contains the firmware
> address, it returns -ENXIO and leaves the resource at the firmware
> address without IORESOURCE_UNSET, although nothing was assigned. Only
> the conflict path restores the resource.
>=20
> Restore the original range and IORESOURCE_UNSET on both failure paths.
>=20
> Fixes: 0e3281839742 ("PCI: Sanitise firmware BAR assignments behind a PCI=
-PCI bridge")
> Signed-off-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209235848.2707=
-1-ilpo.jarvinen@linux.intel.com?part=3D1
