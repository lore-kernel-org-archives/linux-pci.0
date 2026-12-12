Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041348;
	b=KEuzTv3l4LDHraJ3+Jga83rBCCdpNSqdLE4B7aJgtOI7/F0RJtmSRcW6iE3Y+3Y7TSkE
	 5IF25VDWHPJ+ryaIlUhK07YPsdNH2URxs53ga5YcugHbvg0uceVG9xw7IeQD1cMUe6OrN
	 SqEbQ48988xlmYZKYveBCvFk8gsP84g+gvX9F0XPOmeDdLtbrPUzg/6vNlziFAjKCt4XS
	 0Mu725vUKsNpzZceyp84iq5vqoL4obHVUKjXMQHe8Z35OJGt+IzMv/Uf+M2bXcKBeAHGo
	 HOIEoTLKqDR5weT96jeRrsa6d+SKFzzE4g7RXh96lJ3B1L2DXfLgKYJrQsI+z3ZFu9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041348;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=DJyHHGnmyI1QsgIUqY8YMbQkoUCimx354phr5AkdapI=;
	b=4Gp0CM88HRqpAy5pWTSjfh95fyoiOR+Ho84Hna/n/UCof9ZUIebPXgyiDEK4a2pSzjJN
	 HPmdXXvDJweTwq3xiV2nNdzk565Y19APd+2BEVvQtbpSqvzZjzS7Mp4oqi1GP5SWfOhhM
	 FqBxD7MMExgPt2A3vOJ3/uuKV1cDD/n+nk8S9i9RDKMzmDz7cXuCrKTEOeVLEjs57WwZx
	 ooR7MKrL2tfuFv9XOAI4RCsO/Ji4KVU7Jpiy8ij7yzkIG+bgfb5eodjGwh99gH4C6Ltmc
	 2o/OLt2l4mxuM68fOGIrJBoYNxh986U9j2FiWyuMFSKHEYE3dmT2taMwCfDEv6EmwXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XsliFtE2;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF3A606A31A;
	Sat, 12 Dec 2026 02:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XsliFtE2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=DJyHHGnmyI1QsgIUqY8YMbQkoUCimx354phr5AkdapI=;
	b=XsliFtE25/qspAH+nQpMSAZxzjw78947cVVzMHP8gnBMFKA7ME3STSrmyLADjX
	lN05b1wCWJcooZnVCbF6qb0/VqqzjlwGG2zBwGAmsmMqeJFtSCHJwt6hAPvvFWby
	wVN7TUPqDpsaCDYqwAXBBpUpfwU0n3BpLmiaJLOe0NtWY=
Message-ID: <7bf80154-437d-40c6-9460-8aec0988bdad@163.com>
Date: Sat, 12 Dec 2026 10:08:14 +0800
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
Subject: Re: [PATCH v3 1/5] PCI: Use pcie_get_link_speed() in pci.c
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: bhelgaas@google.com, mani@kernel.org, lpieralisi@kernel.org,
 kwilczynski@kernel.org, thierry.reding@kernel.org, ryder.lee@mediatek.com,
 jonathanh@nvidia.com, robh@kernel.org, linux-pci@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>, linux-mediatek@lists.infradead.org,
 linux-tegra@vger.kernel.org
References: <20261112022405.1230200-1-18255117159@163.com>
 <20261112022405.1230200-2-18255117159@163.com>
 <0c4e7529-c658-f841-8967-d32252e83dc5@linux.intel.com>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <0c4e7529-c658-f841-8967-d32252e83dc5@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgDHLECPrBxrmorTLQ--.9668S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUUlkVUUUUU
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7A8w02scrI-quAAA3G



On 11/12/26 18:25, Ilpo Järvinen wrote:
> On Thu, 12 Nov 2026, Hans Zhang wrote:
> 
>> Replace the to_pcie_link_speed() wrapper with pcie_get_link_speed() in
>> pcie_link_bandwidth_mbps() and pcie_bandwidth_available(), and remove
>> the now-unused wrapper.  pcie_get_link_speed() performs the same lookup
> 
> now unused
> 
> I suppose Bjorn can take care of that while applying so no need to send
> another version because of this alone.
> 
> Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
> 



Hello Bjorn,

May I ask gently, can this be included in v7.5-rc1?

Best regards,
Hans

