Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109625;
	b=ydSr/9tQLsKnYb3mQEuGB3EspBGvrxVfecMEI58YiTDCmxgzfxJKk30GUkkvL5L0kNB2
	 aKtkrM9UZHDVIvCTHZgJ0aVLDCZVh6r4j4fyTNZUYo1ViCQDAZuWBLvIhQsBEfONKQJMv
	 W95sFmVWcQq1vYmQ98rLsOqgGuQ+pbnt00kB341V6ISKu2Zd3UGTcEHUzjcRoHq0aDJy4
	 H3mm9x9izEPxX6OxB4ey94yyCb+xaRNI/a5OG7JA1fFvpeAPkfnvU7neX7Js1u6RTStMR
	 38bj0nGtZTCrWgWxnTprJlly4BtlyZMXSYZ4paW7116Cu6zKW9ux4XcSMgddYHJSXrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109625;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wazOjraiq8YBIJT5DG8dnRk10L2NymZUlJpDN2h0T/g=;
	b=IRVX3BfmY+mmDIRQ5ZdvfUAGYmF46hhkJnXek6/lBxJ/wuSP9QL4dJznyeOsD5l/+TCn
	 2Pe2Dtvg1BHlst+6tD4aYCxbVFUYciFakd/8voVxR0oBOL3gSqazRM5fnE6YlTvtlNxSo
	 nFvFcP805N/ojYFU/nBYI3Jvg0tew4AoNrJYCJAiRGLilrxHpn98v3xcdHx+eVrdgOvuB
	 SfyTmN77Nl/p3PysDc5e5jFMMaefGLvK+yzgaBE2I4vJA36ut30B7joThU6+qp/+iODAW
	 1gE6Oka3UYVvh3CZLniG/9XGt5HcWhKW4U/dKd50+Y2L9iho+g4zCCjuS1jfto1t7TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVhTQ24B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2BD606A68B
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 07:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVhTQ24B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768991F00897;
	Tue,  1 Dec 2026 07:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796109624;
	bh=wazOjraiq8YBIJT5DG8dnRk10L2NymZUlJpDN2h0T/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OVhTQ24BPYFa2gmBqgFCKvC0/2qAIP3WDxix5BppOlgp1cTTkoD57h6cARZgoZ3Zx
	 yaCX572Tk/g80wkLbLPtyp6E0VeTJPmseR4Ie26mdp7Y3Mg+aJ7ODva0d7l3zWhUeZ
	 LfodCV2weYaUuyo8I61BFCgokh5MaHt3wx4F1PfjOg27nK0/XdixR4nM0Ebd7bgwm8
	 jJCj7de+c52qLGJpVlJFuFRXZeYqdyHsxIvd9XpfEiQGPbKKrrSMvXIlAnaFIr/fDC
	 CLBiIZQ1cn1otGS1CV+Pnh/hiRf83zkE1Ym5D5sZJQiDGvtajBmzaFAhFhijsPu0m/
	 6ikNfFANqB9PA==
Message-ID: <sashiko-outbox-242758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] gpu: nova-core: gsp: fix the PCI location sent
 to GSP-RM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Courbot" <acourbot@nvidia.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261201-nova-gsp-dbd-v3-0-3ec5deeaed2e@nvidia.com>
References: <20261201-nova-gsp-dbd-v3-0-3ec5deeaed2e@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 07:20:24 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-nova-gsp-d=
bd-v3-0-3ec5deeaed2e@nvidia.com
