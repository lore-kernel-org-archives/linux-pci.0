Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238913;
	b=cp2wEJXXfUkMiZ088tsupWLwouzEU534luhde8t8xag43u3VFQyQPN1KVJBvpDBoaJ8l
	 its/7fZOy3+K+7pRRoJ4NTAc/KT2de7vJ4DEDZyi8AGtZOrRu6cjSQ40M9yPKI7JqEHDj
	 vhZHyiOKQqRokbiU4+OtjhmF90mG4y/U8WTQyiGYf1PRa/5H2LN1xyRib3GpnKS2fb0Ts
	 yeiX49P3bSOvfJQa7UK6KZ5JsOc8pG6xoWVWCTnhcktBbim5sulR49vrRYQy+wHaPneHc
	 pcdnhpmXqaZe1Vy/H/0+vzFYFVpz9WjLCN16mOKbT3kkAqN21Z1EX8at78a6HzpuYOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238913;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+YNTti1VaEw0Px42BZ8gzLJdGq/PlvxWI0tdsNqHn3Y=;
	b=u5nk0m/tJThC0inAE2Zq/JUXHuW6ld6CQ0eu6qzK3lx22u1IhPiKYX2e4jKA2m4X2UKQ
	 ue1huYz+jBtZD2t6KDR4Zt40wTLePhqxAXZA6LdK1/iKEIan5UX/tSEGoE0c2/1zwr1v3
	 ioXQTlMq14b1Xyly2aGmozJ/iH6J1/syb3fhqp4v59a83yVvHfl8NgxW3JM5l7Y9W5tlw
	 y3HklRgALc7WZOgEvGIZzG5YfIPDrpdESC4FuexkI8oX0uvTZ+p0nl85Vp7YjhXFAsqUd
	 Akhp6WFAwCywOQ8/2NFJGSuMmgzRXzzv3jxqHbHIk/tiOLr7PpVnczFVyMvPBYIDB2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iH5XkjNp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BE5606A336
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 19:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iH5XkjNp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71D331F00893;
	Wed,  2 Dec 2026 19:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238912;
	bh=+YNTti1VaEw0Px42BZ8gzLJdGq/PlvxWI0tdsNqHn3Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iH5XkjNpNEREjWLuUofqW/7ejuVc5dncBGZspI6ppUIalBPKnrSVtnNyIurdK07OR
	 EMsyI8eKpvsZZINMLpp79+ntvorYXhHAjf6Va71CG3AEq79YFOZqdZjAv8KjmAuqDi
	 htJWgxnSc5sVskVZGl5RLsdEzdh6VKX0btpbFEhKS2ynbHhYLaPk7W+wjgtB86Y8V4
	 et8L6PdyLny4WCSiKYqTPq9WqcD/Bl/D+/dPWIiONI3fcrn7A2EaRbSrxx2V+Awg3X
	 fKn864PIuotpKTkNuWBAtM2PYv4wnmlRQAeaynHtRQ5htp2U1LA6kwIJeTPOVLmC3a
	 3s8m7Xpiz9TGA==
Message-ID: <sashiko-outbox-246538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v4 0/2] PCI: Suppress lockdep warning & make
 pci_call_probe() more efficient
Reply-To: sashiko-reviews@lists.linux.dev
To: "Waiman Long" <longman@redhat.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261202190007.1852337-1-longman@redhat.com>
References: <20261202190007.1852337-1-longman@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 19:15:12 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("PCI: Call local_pci_probe() directly in pci_call_pro..."): 3
  potential issues (2 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202190007.1852=
337-1-longman@redhat.com
