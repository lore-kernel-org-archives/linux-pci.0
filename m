Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701519;
	b=wNrF8wFHEwa0+3b5HDHylTaXmsNPiyvSoZpPe7bmt+4tb2VOmrDDTjNTYfjlExVtq6re
	 iZmfhqfDxvTDVmXJekQAN+hgyi4jDY4cXVU77kXuHsV1APgvsEQ5G1QJJEUj0cej7ty7I
	 vraybHIw9+iUA0FzVc3QuBGqrqANv17zOkd04Cfa3ZAXTAQQExPyj79+Gn3/TQDTa40eL
	 lT9h6za8lj8u7JnLWXS+M+fj8ZN72B0hplS2LxV4q9ZaW8hH9krU8DpmXnPPRX8CUI8Yj
	 0sMT86Art3Plg1ukfxGgQpKru9mawt0j+Eylji6WUeD8dc9S/1ajBLvzhK08w7rgnSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1jCG91GIhnS0qJNk9q+WFiRkIjf/y1nOzDhDvBsNpR0=;
	b=2jOKRmnCBWh6Kiy8WK3NquKTeQriBASZBjuhBZ9w/NbOd9oBUNjWQNzntMLAIujRC6sw
	 cMUMAT9VjXFO47Bvy7es8ZLQ2pIp8pAAJ7TKNTiyjNAuRRfMTW1nC6OjuTuWIPgS/cn4O
	 sJCGNI+4LYi9l0z0nYwkb+afBJj+TVyk4r1LV2bleeT/0YkZUd80mA90AEO2+9UKsREsy
	 KL21uhP38CY7+bo1aFJMI7jFKZkUXqMIY5JwWf41qP2aeiRu3LdnhE5uH2gkyQPvPrg03
	 CxbacUwqIKR+lJBK08Ttecw434p2Z9Ok8C+VTHIRXVGRuHsl4PDApw8Mw1VgcqxR4Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfcJxFCD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95672606A330;
	Tue,  8 Dec 2026 03:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfcJxFCD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7661F00936;
	Tue,  8 Dec 2026 03:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796701519;
	bh=1jCG91GIhnS0qJNk9q+WFiRkIjf/y1nOzDhDvBsNpR0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BfcJxFCD6YWHgGTAa8VQ4vRSHVHD0DwAvY7Mo/bevw3m65e4wCKmr4pUNtRSupUtB
	 g12qnI3ojQSzhpAPqWTOLnzsC45aQkSvzPVSSedsEhpw4/a8MZBwgH9sdteInm2e1q
	 lrs1x0oGKE3uX3ee3wdt9lD6RmqztbLLwmoBRp7qlPLLqLceMBsmIiWwvaIqGNC99c
	 eCO3D3cNewJuka4QL0k7la9kLLJoup9Pi+P1aMrU7bWe1EmrI5zWIMpgl+8VTD1Uhh
	 qo0Equp1EgzuduH2ZDRtk80CiR1XOlepaehHg5wquK2dSS9kwDisyFNXBTk/YYDrip
	 3RiEcNZuEuI1A==
Message-ID: <sashiko-outbox-255703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 34/34] gpu: nova-core: mm: keep BAR1 self-test page
 tables alive
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com, joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <7f4417619c424dc70b56af326815d933ad327f3d.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <7f4417619c424dc70b56af326815d933ad327f3d.1796642647.git.alkumar@nvidia.com>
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
Date: Tue, 08 Dec 2026 03:45:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nova-core: commit message wrongly claims temporary BarUser in
  run_self_test()
--

commit e476267818fd8958be7f7cd46fe57b76824d5671
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: mm: keep BAR1 self-test page tables alive

This commit changes run_self_test() to lock bar_user.vmm instead of
allocating a temporary Vmm instance, keeping the installed BAR1 page
tables owned by the persistent BarUser until GPU teardown.

> The BAR1 self-test creates temporary Vmm and BarUser instances on the
> live BAR1 page directory. Dropping them releases their page-table pages
> while parent PDEs still point to those pages.

[ ... ]

> Use the supplied persistent BarUser for all tests so the installed page
> tables remain owned until GPU teardown.

[Severity: Low]
Is the commit message accurate in claiming that run_self_test() creates
a temporary BarUser?

Test 4 already uses the supplied bar_user since commit 05e647ea4069
("gpu: nova-core: mm: get rid of Arc<BarUser> in BarUserAccess"), so
this patch only replaces the temporary Vmm::new() in Tests 1-3 with
bar_user.vmm.lock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D34
