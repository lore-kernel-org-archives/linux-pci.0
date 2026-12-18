Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626194;
	b=4jAPF3NvgYKz/9rcl1Ug4Bi2EFbfCO2kdmUhK+9uA8hdTE2dOIigsrIAnAgOqWywARj/
	 ycSRgwY3ovpBs/hfnuk7V9HrkmSrQP1MowRWlkAluhhf9ynf6kUtfIxnhRA5YhKvDh1j5
	 tlIFTFG8fTsUNPvXzsbBII2LYWOu2N84to3mM0xXl15+QA5Hx73J50Yg/y7yKzOUXLgS8
	 E7IB84knaeV+eqbI3/o7Obk25RA/N0d4Z+NQCdZQUNNqtkEdkOXRrNgW1pGslaV2Y+6rs
	 HSQ8qELHLEB3yRQ9bAtQI3BWfNBQv+y2WjEVveM+qqnrWZaCPRU0O6q3J0q2y/nnZNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+1LvC8jskzvJJHsTW+TRfFNfKEDmYGyN34r/ALMNVP8=;
	b=Fzn91FHd7toRGrvLkMd9nqxJCD9Ek/6PiYUFIxOpuAQYq+scXHMfA0Lr6EvR7huAO4SI
	 I7SUj7BGRdf/ur7H2l7gklRTt/tnhci5Ro+PxDguHvWPb+7IYdYJj+kGvnW+KAcuJTF3u
	 ATQt7LotA1CgVmh/8Mwe9JJvXgbSlPmCBBX7JPTByyMm0UD+jjAWEvEIeonP94awSXAZV
	 KdQMl+KqnDth4aQMFyrw4+K9da4HXijUdQs37De+OYaSSALxGOcAogQ3bM1PchyVJIqUT
	 HiTm96YsFp+aXjf6FqSjMFwBKaHMajuthyj9Kou3eMOP+jccoJsezYFY9xnRgf9ar9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJ0eN1ZA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959FC606A33C
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 20:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJ0eN1ZA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2978C1F000D9;
	Fri, 18 Dec 2026 20:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797626194;
	bh=+1LvC8jskzvJJHsTW+TRfFNfKEDmYGyN34r/ALMNVP8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dJ0eN1ZAe/ItDhEhSkKHwYiKt38ZXYfram6zA0LNVHzg6nqunALLeMUJd+gP2wJVs
	 ByQbouV8rJgiXYWVAHM3MTs5uG5xHewd/+8klkF7Sg3WaQ0S51Zhj6FT3pET7V3OoX
	 N7gEPAgfZSNwarR7hECuCYOisYVIAzgA6d0ld1I9Wt6NNGjpE37zZqo+VEd1zkdTrJ
	 jH+trpT9KklxoqZyVH5GrnPZH3eZLe1R5m78tJfTg0VIFe/K+JyUmQqjh3YDicM1d7
	 sp7T50WdrAa6e4h+PwrRjoG1YKRNjaPHS2tXVHYkPnTooZoUz7ocHP7ivJkg86GcHp
	 oGauJkYos2Xbw==
Message-ID: <sashiko-outbox-278646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] PCI: Allow a device more time for its link to
 return after a reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brett Creeley" <brett.creeley@amd.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com>
References: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com>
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
Date: Fri, 18 Dec 2026 20:36:33 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("PCI: Allow quirks to extend the link-up wait after r..."): 5
  potential issues (1 High, 4 Medium)
- Patch 3 ("PCI: Extend link-up delay for AMD Pensando Vulcano u..."): 5
  potential issues (1 High, 2 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-pci-lin=
k-up-timeout-v2-0-4a120cfcc83f@amd.com
