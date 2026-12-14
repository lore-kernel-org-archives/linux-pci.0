Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255071;
	b=uG9DHvnerXvlBcFC3866nRbtkYxrRieIZ0KrPI/1d5Ry0BL6yA/WBlB1ZgCxd15vC7xW
	 +4zodxwbaQ0wpDE98f3DZBjvDgbwG6BmQKwJzOllR/W8KWT9IHjAWv4AlaoD1FOcgQuf2
	 ovKKt59FHeIPyhmlE7Ph4RuUicU6PHXsfn9Qk+3OW6OkOK3sZol7uFSqcM6jqhvsJJDc8
	 asz5pYfwZTWwtFcknvH5ZwB9O8ih4rgA7EgvjL1aNxpOd4hHINdBEz9LKr802KnTQ8KvI
	 /oqwNmDXlLDh63h9GupUVtqhWedxYO1jKf/GMZs8w7/JD7PpZ3z6FsCpBJgtOLKRJCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255071;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gxsGTe9yCyYU7/cXJfuZc2TwvSMKy4IKg4IUbHrU0Ac=;
	b=GYTvKnoYNZStTNdZvM6NQbkTDduQTHsbh3avsgA3HJk1UO6BAPJAPBlPOYc/eC/09cnj
	 2HT8ykgJEKTZxrly6rVrmnxqEZZW/0057kATETyI9RpLGTzo51NttQJHxIvKwqILoJA6W
	 2C9KwwrD384oJWwQQS8YrbmvKWHgVBMsejrMPAh2zf24hpZACq6kdhYjCY7bWlOVdaBrX
	 NS7vQ6jaYxApLhWCDIEeoWiAImuUtYvmtaAHmniUKjdWszhGqx4u3+HDY6Gf0eYap5m6B
	 tpwxSaGycWddiIMpeaz3MDJSfWFk5OnJAMzWYIK6p1PIJw7MQOacp3Bxx0OtAWEw8LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhHdLkIV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEFB606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 13:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhHdLkIV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D92C21F01563;
	Mon, 14 Dec 2026 13:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255071;
	bh=gxsGTe9yCyYU7/cXJfuZc2TwvSMKy4IKg4IUbHrU0Ac=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KhHdLkIVOwt0s+uuTWsWbHj1cQrv543gscTIHFfSlvpwYeWEab6JWSLwZBla8eJ2W
	 CgnAeEz7Fjtf2BPqEH7UuYo9wEjfu2zPpJ6GQvZHmoOkSF8Q0ZZH/MtM5uPjLq2nZe
	 A7cz7xU13heZ4K0/6NHYRyIQWEeXgsPletrQcTnDnei/e5o31+ViZJh10WH14eUfDO
	 x74a/lga5Rnf7b9Cuct3Cm2W7J6wBvrbQOacxLc43YB3oM2Q0eevPI1ll7tEzNfw2m
	 bkr3goJWd4OBWIZKu9rfIHJQOnrEPM9fgDKIWdnrYW2IPRscZ/jDP4QUtCzpQ293yo
	 Et/tBQNbCYdlw==
Message-ID: <sashiko-outbox-268598@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] vgacon, PCI/VGA: Remove vgacon with dedicated helper
 function
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Zimmermann" <tzimmermann@suse.de>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261214132504.27275-1-tzimmermann@suse.de>
References: <20261214132504.27275-1-tzimmermann@suse.de>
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
Date: Mon, 14 Dec 2026 13:31:10 +0000

> Add vgacon_remove() to vgacon. The new helper unbinds vgacon from all
> virtual consoles. Remove identical functionality in vga_remove_vgacon()
> from vgaarb. Managing the VGA console is unrelated to VGA arbitration.
> Adapt vga_remove_vgacon()'s only caller in aperture helpers to the new
> interface.
>=20
> Keep the removal logic as before: if dummycon is available, rebind the
> console to dummycon. Without dummycon, fail the removal. If vgacon has
> been disabled, do nothing and return success.
>=20
> The old code used to test if the given PCI device is the legacy VGA
> device. Now perform this test in the aperture helpers before removing
> any VGA drivers.
>=20
> v2:
> - vgaarb: no longer include <linux/vt.h> (Sashiko)
>=20
> Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214132504.2727=
5-1-tzimmermann@suse.de?part=3D1
