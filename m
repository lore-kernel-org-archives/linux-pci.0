Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959874;
	b=1iASojrG4UJIlTzuz2TKVEAKJqUA+blKljOr59Szd+qEk4B3xbyM8H73owDh7jWRW8bA
	 IrPonUiUKoMCZWKq0ygKaygsE7ebcLrPHSBI9SE8TVrNscf7IIQOgWODH6s/9D1e3CbNJ
	 z93EH0z8Zw45/3v7adcTA75Qy/2EfMYqip5A4dwPDCwdvtqRBmSsQ8lqOC2mxsqbeoqA2
	 xM/c7LDV0aK4L3nnA2zpMZ5SPy8qH+R3/PCiPlJD96bI/JiXOA1aVuyc/xxChDFek9utH
	 iRfFdLs+A1lk5NtXBu1IlaGH4ADuxYlt+hJxqIf4vYMfMRp0kLA2HRlSMEobTgJgs9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959874;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=JO5SSqvJUsptQZEkkL1dl/DeOAK4QXJKvsJjFkLyS5I=;
	b=l9kULXpoM6yUtOafPOALLLxx/QpkLS25pq+E9uU9RwI0nrqBhy0Nse5Nx9i3HmhcrsU6
	 4mLuVSQSmee4NFf5pkp9riQeGSV+3SSLWXCO8p9c01V2gQYL+ZMOGHRuuUgUpWWQ1hW7h
	 bjVJJXCKo14wmKSap1v1Bc5OqYQNkbvG2O0+sajwVy3UhRu6AKYie7p4vbUbZ9CwIlLNY
	 SZigQ0LkSgIP8EQF4fPjIgRIE/DOYf6nvX84JhzDGbEv6/ObSLu0Brbzn9tT3dxI8YZdS
	 dkTMoLPLHYwyVB1gl0y/W11ivvSza75ktb3KGNBtrXdWdJv7gFL04/PkhfO94vS9tkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bkG6OQ+7;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F0A606A32E;
	Fri, 11 Dec 2026 03:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F0A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bkG6OQ+7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=JO5SSqvJUsptQZEkkL1dl/DeOAK4QXJKvsJjFkLyS5I=;
	b=bkG6OQ+7Xn7Badj1HI/b5f7jf0SxIXG+YflAf74KAMRz3l9pRqLmalSSQdAdAv
	R5fPkdu18aFcAuoB3dqUVlT067e7yRZAKrFeusBdmdeH3J/0C7UIslkFWQXae1qn
	gP1rWxRnFtEZyY+LegiwxBjKcvJWvB74+BYpRb7R5Xiw4=
Message-ID: <c3b5722e-b5cb-44d4-9a44-5da8a6f88fc3@163.com>
Date: Fri, 11 Dec 2026 11:30:37 +0800
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 0/3] PCI: Replace whitelist/blacklist
To: Bjorn Helgaas <helgaas@kernel.org>, linux-pci@vger.kernel.org
Cc: Manivannan Sadhasivam <mani@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Leon Romanovsky <leonro@nvidia.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 linux-kernel@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>
References: <20261210232256.2020426-1-bhelgaas@google.com>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <20261210232256.2020426-1-bhelgaas@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wD3X2JdbhtrZnVDNA--.10411S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrur1UWr43AF1ftrW3Kw47CFg_yoW3AFX_ua
	y5uFWfXr4UKFy5CFy7GrWfZrykCa1jqF1UGFnxtFW5A3ZxGF15JFykAr4UXF1UWrsxJF40
	kryUJr18CryUJjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_g18PUUUUU==
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7B5U92sbbl5KRAAA3f



On 12/11/26 07:22, Bjorn Helgaas wrote:
> Rename whitelist -> allowlist, blacklist -> denylist.
> 

Acked-by: Hans Zhang <18255117159@163.com>

> Bjorn Helgaas (3):
>    PCI/P2PDMA: Rename whitelist -> allowlist, blacklist -> denylist
>    PCI: Rename whitelist -> allowlist, blacklist -> denylist
>    PCI/ASPM: Rename pcie_aspm_sanity_check() to pcie_allow_aspm()
> 
>   drivers/pci/controller/vmd.c |  2 +-
>   drivers/pci/p2pdma.c         | 50 ++++++++++++++++++------------------
>   drivers/pci/pci-pf-stub.c    | 10 ++++----
>   drivers/pci/pci.c            |  4 +--
>   drivers/pci/pcie/aspm.c      | 22 ++++++++--------
>   drivers/pci/vpd.c            | 30 +++++++++++-----------
>   6 files changed, 59 insertions(+), 59 deletions(-)
> 
> 
> base-commit: ddf4e7a4d89b7fcc23fd2dc59131799bc614b4a9

