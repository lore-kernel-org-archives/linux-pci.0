Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.183.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106405;
	b=sodFYNRu/eDwd7EfrEnp0NBmeEEmRKUiOkbWJR6B8lu/iXgBzGUqvn30yUubFNAoK8EF
	 NH4kfPxfnhynMoxPrCEZmfX46LaYbg5lrYrM7a/Zp0lusXuHen5BB+afGyn7JbjwVYe6v
	 pVQ30/cEmPjOojdEQYelhkIr9EB084CgP1hyx3tySgYRtuliK9aCswsdP8St/IMimd7r1
	 NIP5cf/QdFCgeK8n8EMhW5iwm4Zz0AGWkFxM2hK2QONvaLvULVQ+YLpIOjzYHm/kDeoKG
	 LWUzmrw/5lm4gfbcqpQoJNbuH4RYzjr69fkFImehOm+vCVKsm2RUqjVnvYUX/ohAJag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Sony-BusinessRelay-GUID:X-Proofpoint-Virus-Version:
	 X-Sony-EdgeRelay-GUID:X-Proofpoint-Virus-Version:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Sony-Outbound-GUID:
	 X-Proofpoint-Virus-Version;
	bh=lrHaaag7fFTRSXMbRN+1W3XNRdttvKtxuADvxuffT04=;
	b=1WHCRnHKh5luqraF9Trb2CCueS9VrIT6ISjasCv3h9t/x4H/hRgstNktMlM9ewcLm57E
	 RKLza6HqgGKxb//bJU6rKKqS3qBGhM+cazYXTx4zvzdQRsvnu0IZkjF1bTakn8vx7rEyB
	 +1UjT3nSJ12z53vEWX1nLKMZ8oQ9FKFFXLPuG9tIApwG3XccRC6MYwIYZSd2zVhLQ/LUC
	 rqnImYHLTfC5+AjxZXDY3scyCeDPAQH2DoSLeHmqecZkvyDNxu+qN8NhWr9rGM9k6RjET
	 4VThA28bw6XrC+6n7hUwTyHge2qokH30IUjQ13ImLOSOw8OKhmboJusRGESbzvW2xKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sony.com;
	spf=pass smtp.mailfrom=sony.com;
	dkim=pass header.d=sony.com header.i=@sony.com header.a=rsa-sha256 header.s=p1 header.b=ahfoEXgv;
	arc=none smtp.remote-ip=185.132.183.11
Received: from mx07-001d1705.pphosted.com (mx07-001d1705.pphosted.com [185.132.183.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5518D606A31A
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 06:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5518D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sony.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sony.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sony.com header.i=@sony.com header.a=rsa-sha256 header.s=p1 header.b=ahfoEXgv
Received: from pps.filterd (m0209329.ppops.net [127.0.0.1])
	by mx08-001d1705.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12IVAc3415421
	for <linux-pci@vger.kernel.org>; Tue, 1 Dec 2026 06:26:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sony.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=p1; bh=lrHaaag7fFTRSXMbRN
	+1W3XNRdttvKtxuADvxuffT04=; b=ahfoEXgv99m8f3GTCHX0kNTRKt1uOAlZq3
	564BjxWDUnbwA+d5VTwhAaxx1gVVldVJp354iySg8I3Gcz4bx0SeN1UOZFCH5tHy
	7j/FA7gASu3D2y0a/vLFbr63V6C6T7E2PbsgwuBhbaCmiHMrTFa6+8OFf5ag7si6
	bSCj4Gr7rlQ0Am9jSG+HjeOHlJlyUHNdlh9vWrWANE+aeSEiQ/nt1Cuic6dnoGIp
	PnRMlLkHBPsDEERFQ33kDgNUjj4TOeI6Ru7SnbpEPqoLNb0RzDliAX9q5Urfz6Qk
	cBkaLxx3EEaIbf4tR+YheFI+4h7tfkOGqCjo2kNORM+AC/0zSwlw==
Received: from ppe0a03.dcjp.sony.co.jp ([137.153.60.36])
	by mx08-001d1705.pphosted.com (PPS) with ESMTPS id 4j7nkwktkm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO)
	for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 06:26:33 +0000 (GMT)
Received: from pps.filterd (ppe0a03.dcjp.sony.co.jp [127.0.0.1])
	by ppe0a03.dcjp.sony.co.jp (8.18.1.11/8.18.1.11) with ESMTP id 6B157aa71605020
	for <linux-pci@vger.kernel.org>; Tue, 1 Dec 2026 06:26:30 GMT
Received: from usculxsnt12v.am.sony.com ([146.215.230.186])
	by ppe0a03.dcjp.sony.co.jp (PPS) with ESMTPS id 4j8acd2pgj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 06:26:30 +0000 (GMT)
Received: from pps.filterd (USCULXSNT12v.am.sony.com [127.0.0.1])
	by USCULXSNT12v.am.sony.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1672Ww610857
	for <linux-pci@vger.kernel.org>; Tue, 1 Dec 2026 06:26:29 GMT
Received: from us842f57abef3e ([10.10.10.214])
	by USCULXSNT12v.am.sony.com (PPS) with ESMTPS id 4j7p7envae-1
	(version=TLSv1.3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 06:26:29 +0000 (GMT)
From: Maciej Grochowski <Maciej.Grochowski@sony.com>
To: linux-pci@vger.kernel.org
Subject: Re: Fwd: [Bug 222345] New: [REGRESSION] PCI: bridge window sized as plain sum of children loses NVMe/NIC/GPU behind chipset bridge on X670E (6.12 OK, 7.3 broken)
Date: Mon, 30 Nov 2026 22:26:28 -0800
Message-ID: <20261201062628.5395-1-Maciej.Grochowski@sony.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <bc2279d2-3b1c-49ed-b054-1f15e3844328@amd.com>
References: <bc2279d2-3b1c-49ed-b054-1f15e3844328@amd.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Sony-BusinessRelay-GUID: JwG91c2MLJp4kZQJv7CVPQZK8XUqik67
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Sony-EdgeRelay-GUID: rwrVbdJuLEFGgtew6_VJb4JxI1uQIu8V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-GUID: sEt6rrJuqPk06B-rc8XVQiuMNMgb3LJb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNSBTYWx0ZWRfXwhehZjP0WxFP
 1Cml8r0E1gdBt95oDWlaVRsh6H/YElKMIZUuhUqUgekWItUaoTe9lGHhwv7cfUmiPcrEtmx+e6F
 tkK1G91yPMMnvlzFcwQDLtmva5yHqffcTssqMi5lW68bh/Es7qys
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNSBTYWx0ZWRfX91VFv7OvTq37
 aBw4wvcgsAtsfTv+cJlolJh8qIAX429SXLPPLFiOlI1FScPu7uwPgKcQ5UCbd5Cae+tQdEQVPJK
 RDnM6JEl38GKtE4o52dzD86fOjYCh5934esfAwkDRuF+v5i1wsdKMoYLjV1v+C7OXF1XoFsXEuW
 5kXVlR6LgCWCXHFsBgdj9jcozSrAtP0PtGg1+rrCylY24NdFshXAm5mu8qkhg//HlIgRGZMhVe6
 SH/v68leefx7G/zA/b31pz1DmcIciIgXiCtcUV5LEx/0KPlwcNsTKI7FeicgsYLunfka7tzYgNX
 iKmA8AICoHsykVUHGWn62ApVBq+KfNwJP9wZgwb0i2dmM2V/RkZwhyKk2uG+6+upsZb1KehH3Ci
 VynWsbrdlWc09ar+ucsm/38j7iM8JJxee3JZlXoIjr6UBBDw7CVvncIMp9SYOqw5g+XnWeAiFh6
 piqglMtaWBz5soM7nqw==
X-Authority-Analysis: v=2.4 cv=Q+pHcI2a c=1 sm=1 tr=0 ts=6b0e6899 cx=c_pps
 a=Ewdmx9ftjqT+CRLg5iIHDw==:117 a=Ewdmx9ftjqT+CRLg5iIHDw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=KAb5x4SsHD3PzxGk7EmX:22
 a=pQehfwC0D4oxWvs5GOjV:22 a=6NkMJ0rjSd5oE1dE7TcA:9
X-Proofpoint-ORIG-GUID: sEt6rrJuqPk06B-rc8XVQiuMNMgb3LJb
X-Sony-Outbound-GUID: sEt6rrJuqPk06B-rc8XVQiuMNMgb3LJb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01

Hi Ilpo, Mario, Bjorn,

I wanted to follow up because we're already using the allocator changes
from Ilpo's v5 PCI resource placement series in our downstream kernel, and
I think we need them upstream. We hit the same problem on one of our switch
setups. Five of eight endpoints got BARs. The child windows fit on paper
if you add up their sizes, but once you account for the alignment gaps,
the parent window is too small.

I've posted some results from earlier revisions. So far we've tested on
arm64, and I've also done some limited
testing on an AMD EPYC server. We're still working through final validation.
I'm happy to post more results if that would help. Are there particular
layouts or failure cases you'd like us to try?

I understand that this is a fairly big change. What would we need to see
in testing to be comfortable moving the series forward? We have quite a few switch
configurations we can run it on. I'd much rather put that testing into the
upstream work than keep doing it on a private PCI branch. I suspect other
people with similar setups are in the same boat.

Thanks,
Maciej
