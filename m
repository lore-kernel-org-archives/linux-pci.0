Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436421;
	b=xejC0zIylBvjQuE3jQkHZ0ILud0x/MR0zOQuYKax0s30QBZX/8Ew0qZ0q9p1WMZHWaw7
	 Hqr4zztwC5m3aVcwALmdoed8zyoivcL2P9Wd+FA59rltfkBXRmvjncXsekACzcX8aWJiu
	 uuCxH2dAtmBsI5lXBnJZY03bUOd2obA5G5HIvAdzer3n9l+7k45y3G6WFa+Q6omMCTlpn
	 acMrt8PTcWcw5hjdTowFk0vSWMcn/oDuRel8WDtbexfdHu1vKbRG7Sffx0qKReUaDiCFc
	 MGUvsIueJuLEsUVVbmLkzukXu3lNAUSmZVAIa4lwLctS7Mh695sIXJgPtvxf3mkUudg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bXtOtUc8auy3csgtv1uYxvY/+V2ma9maJkHfyeWhzNg=;
	b=hrK1WxHeZbubfdGqfUD1PtjZTjGW7SH4ShIAtgZMdvKqTEalcwxMe8qIgQT1mV3Wg5PI
	 DazawJLg7UntO4iqFyZaSA0Szg76zJY4UF9bEpbwo3TrThKAD3xwgXHYOR7JgBLFUAY0x
	 80UPmNxpMg8kqB3miPZzaMnwvll5pS3dVspp4amqU6FKcw6aBEeta5XVFvzIY7Pi2bqFW
	 cTuW/wxzSsXb3Z7UTjloWPhjKXlTeahBi4zixuh4laQVTGkHaGQSp6a1LK0j1MHre0ZSA
	 +MkJen3fhXr5nP9SrGmn0wXloxwYtupE2TqJLavtQgM2yYTN6S6/S6SnhMxvNrEx0xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4jfNS8y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9233B606A32C;
	Wed, 16 Dec 2026 15:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4jfNS8y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360AA1F01562;
	Wed, 16 Dec 2026 15:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436421;
	bh=bXtOtUc8auy3csgtv1uYxvY/+V2ma9maJkHfyeWhzNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b4jfNS8ybbHs4dWDuZRy8bSRRjMvZFexzhehop2u9ZTzE+ptlP8zoF0bvr9cGFqTb
	 Wnkjjt7YuLU0EYj+PNGiYsxTBfsXg0Ja8jd8vfGXC0yfZUzZUoaebhFIaPGfnokF+V
	 mqryVF01sB1jtzvAJN1XuzfNBh7639X/Kibei5tlq/OGSfMFDQcJNgq7EObtDWE47o
	 xvuc+1Q59MSSAmQ8N7NUrwVNKWsDCGsLskRxlOsiU0JEMs8lOiEwjsZ3Ti14bJy/4Y
	 z87NLoADNao2lEMM7PJOujMM/usi1d7hl1lhykp4Y8LoyaGR78CdTldu4BDteheWip
	 zjJAsNpL/GfiA==
From: Sasha Levin <sashal@kernel.org>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Imre Kaloz <kaloz@kernel.org>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: Re: [PATCH v1] ARM: orion5x: convert to pci_assign_unassigned_bus_resources()
Date: Wed, 16 Dec 2026 10:53:39 -0500
Message-ID: <20261216155339.894391-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216003517.GA2634852@bhelgaas>
References: <14fb7101-30f7-4791-ad26-4d365e66541f@sirena.org.uk> <20261212003227.2324216-1-bhelgaas@google.com> <20261212162121.2244507-1-sashal@kernel.org> <20261216003517.GA2634852@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 06:35:17PM -0600, Bjorn Helgaas wrote:
> I think the safest path would be for me to drop this patch:
>
>   2a132cd3f0ca ("PCI: Remove pci_bus_assign_resources()")
>
> from the PCI tree and fix the remaining users in the next cycle.
> Any objections to that?

No objection, that works for me.

-- 
Thanks,
Sasha
