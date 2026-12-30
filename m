Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620296;
	b=eQfdcZDsWbnpkZDhQ1RdOsMKtD56ZWsPWYyTG1axIQGJull2yLmSkwnIpyhq0TJ+W14d
	 Xeir2DhIxa1GH1ZEv5052gFAqHpuiRHLFA0xvmcEcJgZ2g2o2LPB0Bev1y9RvXfUxMy/l
	 AgO+AptqTvE2Eo2ABGZHVl1dE/wTFi5CWe6Ub5HHy81ok18o+iHu0Lfm92NTUt59fvfxM
	 WAVatU5kRB/5QO/1ADkRpJsOr8ilLE0hwKnVK9Se+WKeGSbHvLC7J4suTYfNTjx21gweZ
	 tjO92WA0rZs9tubDQPKc23DIu9HCwbXyT/H2HGkZDPxWC0CyTEkQpHEhIdA4JT2Af6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620296;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bEoqBDfu1kdaTqellF5pCzx6Sxt6m19RjUqE1By2L8E=;
	b=GPTQRS3VHFAo8qC/8J2vzRUWd0Aau5hcwUUyFg9yrI4LQIO0ymHpjxdm+AdCqbqqdui/
	 wjTLHys2yTqtU64cyII47Kfo6pX9uVhsaGHeyKzeDsuiSHNAaq+JJ+YpgI8TPeLu+0zPD
	 IjMCwOgdfp++rpbkJp+Ay/57PVW+1ivyJbejvfz+63xkdMj6tQP0dT93xQDQKjUiU+ENm
	 ChwFMt9O4jPTqdcU9/7oAy9BpmnRxrsjQ6ykXtgFngFFxrl8ykRWyNK1+qBXcmR8LzZ+4
	 BriWoriWsgoL9YonykpC2oyqc1ERdM7PuJmiZNZblHWfJfr7CNwomXTiKXCwDtw2WKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPLScQtz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CEE606A6A6
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 08:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPLScQtz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74D501F000DA;
	Wed, 30 Dec 2026 08:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620296;
	bh=bEoqBDfu1kdaTqellF5pCzx6Sxt6m19RjUqE1By2L8E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PPLScQtziqwKBsp67RYEB0GIoH0NhFMNtx/YwvcbVXKqMuNaVfgquISE/XViGiGwP
	 fT4vN2viCPk1mnQ2tSY82PjKLQX/95iklyvMQIuVC73uJ50emuRRHsbTU9auyzSK8C
	 gCR7t8Nc4oPNtNmnj4LeddZMeeYCQPk5Ok3uxh8O+5+GfT7w2U4aKlZX9vU2D5yp4e
	 Ae9slLee2VXoohmuLii9O/TlwuQjv4xMt7FXSpt98iPxpSCaF+2bhcbZAKDbYgnvTq
	 9+N2bvZGAAshliVU0yMwx7KfcAiA7ZVrJDF+M22DmmjLSYLHlah6gxHIh0zEZVHYA5
	 nlq2lgMXp0L2g==
Message-ID: <sashiko-outbox-292510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: Limit Intel SCH EHCI config space accesses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gabriel Gama" <operatingsystemsdepression@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261230083900.32306-1-operatingsystemsdepression@gmail.com>
References: <20261230083900.32306-1-operatingsystemsdepression@gmail.com>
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
Date: Wed, 30 Dec 2026 08:44:56 +0000

> It's 2026 and this damn erratum is still causing system hangs.
>=20
> Intel SCH erratum 19 states that accessing PCI config space at
> 0xc0-0xcf, 0xdc-0xdf or 0xf0-0xf3 while EHCI is processing its
> schedule may hang the controller or the entire system.
>=20
> Both D1 and D2 are affected. Intel's resolution: No Fix......
>=20
> Limit cfg_size to 0xc0 for 8086:8117 so userspace cannot access
> these registers through sysfs or /proc/bus/pci.
>=20
> The PCI PM, debug and EHCI legacy support capabilities are below
> 0xc0, as documented in 319537-003US, table 35.
>=20
> Raw PCI config accesses are not covered by this workaround.
>=20
> Link: https://dtsheet.com/doc/871924/intel-82us15w
> Signed-off-by: Gabriel Gama <operatingsystemsdepression@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230083900.3230=
6-1-operatingsystemsdepression@gmail.com?part=3D1
