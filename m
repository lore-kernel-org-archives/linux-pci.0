Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629500;
	b=YWMw23AiBmvCCdMloKGy6M8y5tTZhzI4XiNl+3Ppcvcf0g/+O+oKJA3ts/5oFZBsAhRb
	 RU8gia8J5iTl2uGOu3ltkbdAbfTEasg2J3Ygs7TvDZiLE7MzaX/Vq0K/ogGFiN8gQXix9
	 Qwd0tqdPvXc2pM1eqdmcZPsN0ry91l20sslWxiYbTcRbLufkj274vHP4cXi4XPMKR+YdR
	 jdp85IymUItxBQxxAMGME0zOPp0AIXLL/4E0cBAUh1QpipsMp2ESqUh43QVJqC08Pf9t+
	 N5lJJvZH3Lkg9uNG5KFnOMyh4LE58+kCURe7+aXVNxyRY94F5xy/aJGeA1JJerSzoSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A+SA3HUcM52wAmMPAGmHx+U6yafYNbqVj+JEZzTC+Gg=;
	b=4BKLtPugv4IM0cjb8p+LSkxAKbeZ8P0bHfD23QOweJm4yoxCH4DVbza5M61NemIoxeBs
	 RuEWZNuW2wxifefScxmKnsWfdTmvoxNZXtFiqkYadP+ebVolInQAqm+IzkswB+qsl9QDI
	 BTouJXHMrVJ+nJCd1SHy+haDX8MDdUQUW3j9dUuyuXaT8G3aGXdNGnPfE7C/l1lS+0YHA
	 muRlQUcL+ZClIka1uR7rNghDkrifdnp3IxEFUHqHeOgg2qTaQLD1xZyaQlbnFExATSf8z
	 ie2gYB5c8xPruAwDMGo+nxR0/GiuO6uuHExXjHvrqLoAJSy0BvRVpxNOcxptB0ABguA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzKLSCJA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073AF606A31F
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 11:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzKLSCJA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1BBE1F000D9;
	Wed, 30 Dec 2026 11:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798629499;
	bh=A+SA3HUcM52wAmMPAGmHx+U6yafYNbqVj+JEZzTC+Gg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BzKLSCJAJhMnLcm7SaiW7RlXHG1ZmhsiSxZFe5SopecEBieThId+iZ+9duDl8XEAe
	 fTpW36npEDEBi8NUKR5gvu0+Pi2hS7IksGK0NsZY4AtmobilXABuDhmBwA3zS/7lHZ
	 LIyIjMO1ZaRr50yHh0sqlTVC+C4dcmviGsL+puX3Dlc+wBbEpFkjzYVtonjCYsqo/L
	 AMlo0H7gaiOBNMDwCSENcfjeEFw2Ln8AaRPLG5WlzPPmbkmGLz8uL3JcToWjyY8YQP
	 RktZ4VvCmAuDJCRlSO2PAW0704BaMQ37hVsocMUAZTHRuIk1bAv6AgWXGDu8v/o8C/
	 Gsg7yYCks5EJg==
Message-ID: <sashiko-outbox-292750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] Allow reusing PCI domain numbers in DT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cui Chao" <cuichao1753@phytium.com.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <cover.1798627369.git.cuichao1753@phytium.com.cn>
References: <cover.1798627369.git.cuichao1753@phytium.com.cn>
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
Date: Wed, 30 Dec 2026 11:18:16 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("dt-bindings: PCI: Add Phytium PS PCIe ECAM compatible"): 3
  potential issues (2 Medium, 1 Low)
- Patch 3 ("PCI: ecam: Allow reusing PCI domains for Phytium hos..."): 4
  potential issues (1 High, 2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798627369.gi=
t.cuichao1753@phytium.com.cn
