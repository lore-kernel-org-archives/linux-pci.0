Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278560;
	b=sc0i4BOjAAPEjnZTY2a5aTh/9/IbRCdyHHtxTdW+HVwkWs1aOgZk2Wd0cgu4HENHFPTn
	 JOdGZ30kd3J+jPmni8qjuERtFKYa12oUmtfsvW/K33X9b8lwOpTdz8LpAvNVjCIijxE8d
	 wj/SNvqDBxXq3TX+96VqMv8jr2ePU1LV3z/ruYdTg2dkc0hKI5iQSdcjolmB/HTKc/Ahv
	 EMct5LAjfOlZZA4pTqRv+UISIZQ/Ba99wYWd1a4JO17MZq9diMh98rcCoVRyaiQa7SMzU
	 GVDT0wBwqVpS6eOIjMbDkpAaQuAwuZ8Etkkvkn04vTFtkRRR7Zj3qiFmjm6WyZp22Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278560;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aMDfhmttq0dYFdZn+XR3qDvTZGnzsgLAh3y0KpLPXv4=;
	b=eN/FOnffc+IFL7MgStxaexunI4h6oNpo8DLtSCLoobqt3kCz8/Ke6OAvhdlJseszoVGv
	 2Y4xWfJt7r8K9QJC19htIUr89DvGyVxEqDRxFrui0/HfzNjCfd0IwqLm/9GFYi6AMamgA
	 5A9CIuHNJvbC9PLD3oKeYM3h/0MS20i63n1/2I8PqSEeNAG/scCp83ZN2IWIRuQ5Q5lYs
	 LSx0iVrlC3MzGIRc4Ta/u+T2nYOKTa9B3eORu8LuYaaTqB6GKLZhVyu5heoPZ4kx6rEcC
	 YnxU56o+u1wIRBpYucSJQdh5kMOvXepFihf5cNVvgmYrOV+t0FG2Xcp09AIMAFaYuAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xpjn+F1d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1085606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 20:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xpjn+F1d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40B7C1F00936;
	Mon, 14 Dec 2026 20:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278560;
	bh=aMDfhmttq0dYFdZn+XR3qDvTZGnzsgLAh3y0KpLPXv4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Xpjn+F1dfKkTKOzGN+SqaTFnt+5TG2qNJ227vzz5o6ByysPK99j8IAy4sKEsYlwPT
	 kW9q5loYhNGE9dmNFil4v06WfHt1w//4cI6VMya+fcHmd58qVBNhjGgjzoyyF5c2V9
	 EGGAVAb9gX2R7Fdw9E1JRAeLvTnqD1HIOo+szIyHe8eayzbjPR6mOhncA99N7dWH3q
	 pnjL0tqNm3P8dZ3Sj4DG/gwMc9MT/yIY+mmSOn5wnYDhsRwQwH8aIK/LGN+lLcLyI/
	 z49IYBGPN6AEo41PJRAxe77M9nxCwx38GOII+xjmJDYLiVASR+cpOH9e6PAwxwefxq
	 2N0Kju43b3ldA==
Message-ID: <sashiko-outbox-269397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/16] PCI: Resource release fixes and improvements
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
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
Date: Mon, 14 Dec 2026 20:02:39 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 1-3, 5-8, and 10-13: no issues found.
- Patch 4 ("PCI: Consistently use Header Type to detect bridge h..."): 1
  potential issue (1 High)
- Patch 9 ("PCI: Do not release resources with children in pci_r..."): 1
  potential issue (1 Low)
- Patch 14 ("PCI: Add iterators for devices and resources in bus..."): 1
  potential issue (1 Medium)
- Patch 15 ("PCI: Keep the range of fixed resources when releasin..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 16 ("PCI: Release only PCI resources when releasing a res..."):
  4 potential issues (4 Medium)

Detailed reviews have been sent as separate replies to patches 4, 9, and
14-16.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214193310.1954=
-1-ilpo.jarvinen@linux.intel.com
