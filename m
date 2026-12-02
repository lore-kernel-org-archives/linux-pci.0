Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.13.118.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191708;
	b=w0GYvWsYyY61YWQ/VxgRl83V4nZZEWOV75LTeJl+mNAXDvF3mqmgrqD1oC4FRN33Yb0z
	 nCeeCJXTNf8AldQAF+rJCarFMVaqNeS/3+ULGXWL//NmTcfYfVPtQ1QEyZ0j6k1ty2klE
	 4qt/Hdhus1FmXwi+M8lVBLoFBsBb6FNctdL2zMMZHbS8+mzELRktPjOP5Cy8CvAOAckr/
	 DMmsVQJYWzyZWTbdlnpUeROZ9wTwm6zk6OpwxNOLZEpU745HsURRiA1PUG54n1JHVgDGq
	 18h41+G/h4KeUNpYU4gR6ai2pDVpFEKRFKza+AWeHAUCitPWPgADjxnhUdfMD8bwsBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191708;
	h=DMARC-Filter:Received:Received:From:To:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=3WYjQwvbL9wXikE2/InENqgQQZ+l5H/98TpWy8mxvqg=;
	b=eU35aIq8nTm5CbUtAhm4FXfSz6l5nKjeVyrW28qqiPZjzvx1eZjzbbr+ZVcVYtR6gSfQ
	 btjgG2wJQjymTpfhCmIHoM7Tnxm6SyDlzloi2h2mB5UAmwXMUlzY3NOcrDm8hiTXHkdpd
	 NKEYQ+Jw+A2t2u/pwUXesCloAxPeBGC7i2zdulpVkTSxCIEj24xoqYJj1RasJxEh6bRNm
	 /IYfL+54Y434/FPjFn5zr9L9DcgsIMdlR4lFgqMGS8e+lI9fbj52qhFoCmb/LePAv8iZx
	 7/0Zh8jfy3pzb1pWpb2G8CwafGiFE+2yHKq3F6jaNXTYjnZ50HNaCY5zmHgRB3IZDBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=asrmicro.com;
	spf=pass smtp.mailfrom=asrmicro.com;
	arc=none smtp.remote-ip=210.13.118.86
Received: from spam.asrmicro.com (asrmicro.com [210.13.118.86])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CED606A331
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 06:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53CED606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=asrmicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asrmicro.com
Received: from sh-exch01.asrmicro.com (sh-exch01.asrmicro.com [10.1.24.97])
	by spam.asrmicro.com with ESMTPS id 6B26868K071064
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL)
	for <linux-pci@vger.kernel.org>; Wed, 2 Dec 2026 14:08:06 +0800 (GMT-8)
	(envelope-from xianhutan@asrmicro.com)
Received: from asrmicro.com (10.26.130.183) by sh-exch01.asrmicro.com
 (10.1.24.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_RSA_WITH_AES_128_CBC_SHA) id 15.2.1748.39; Wed, 2 Dec 2026
 14:08:08 +0800
From: Xianhu Tan <xianhutan@asrmicro.com>
To: <linux-pci@vger.kernel.org>
Subject: Re: [PATCH] PCI/PM: Reject invalid PMCSR when checking PME status
In-Reply-To: <aw6fVxkpUjuD3zV5@wunner.de>
References: <20261201072501.2340605-1-xianhutan@asrmicro.com> <aw6fVxkpUjuD3zV5@wunner.de>
Date: Wed, 2 Dec 2026 14:08:08 +0800
Message-ID: <20261202140808.reply@asrmicro.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: sh-exch01.asrmicro.com (10.1.24.97) To
 sh-exch01.asrmicro.com (10.1.24.97)
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:spam.asrmicro.com 6B26868K071064

Hi Lukas,

On Tue, Dec 01, 2026 at 11:20:07 +0100, Lukas Wunner wrote:
> You can just use PCI_POSSIBLE_ERROR() instead of checking for 0xffff.
> I'm not sure whether checking the return value is necessary or useful,
> usually checking for PCI_POSSIBLE_ERROR() is sufficient.

Agreed on both points.  The PCI core already sets PCI_ERROR_RESPONSE
on failed config reads, so checking the return value of
pci_read_config_word() is redundant.  v2 will use PCI_POSSIBLE_ERROR()
and drop the rc check.

Thanks for the review!

Best regards,
Xianhu Tan
