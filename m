Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.113.20.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796510681;
	b=sNsFIna2iWsSAYzc7RTY52cVF0PEtCJ7dKEaK+KeoqmR5T8bnPTVdu1WgE3WMrN+pGeQ
	 ht2zvqN8TQhNwD7CfqBZIp4Pv/ihV8j3JUPBwlMO+120W87ykZDpFV5BmfD7o77OTfHI/
	 IIpZdn28oOLfpq6bHgKJKl9ZIIDxFckC1SrLqapqJ2gYek95QGH4tyWlZ07e5JIO31R8o
	 3eeehPyngNfAMvhCHFMIbwyOxkXcrGsHQ0Ky7UCZoNFQbgmgT65BCpa9r8yL2w6pmQZSv
	 hsxmtF7eqCJWsQWbr6bRkU9RtJtbPT0oOjqLbSBvEmAW9p9dhT/DLd2A08xEZu3XrHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510681;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Q3Ks1QDaalMbUz3c4OmSEewLbJIdMqgbVWyc0xiSoCU=;
	b=mMBCP9wAjifoDVlPSmvbjC+v19xStvwedcOvsSUGBa+1V01/1WeVxWPqNNi3DJvZt0Fc
	 9gRSPEJMpgQqcKnvyaMe3A8h0sBRvK5wAG98FF6xG+8iTSHWqtIIAihZwdln4aWLD4rIh
	 D/RzLQURmdXzKTJzS47Aw5AN9MDQEbrD7eE1cQUwoKRi0i1viI3zaSWnbzXUGfqZ0gVBa
	 xjpASBdz1Qm2P47AGH7B4YwBIdLZW3eub7AewwPK1fwnUB7r8+mPak33kY/mXaLRWJRod
	 S3s9zHnW7P1QgadWeei1dDWPNoCCpM19UthYAw4jVVLZOw8gqxzVwiMLTkOo7oXLilA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucw.cz;
	spf=pass smtp.mailfrom=ucw.cz;
	dkim=pass header.d=ucw.cz header.i=@ucw.cz header.a=rsa-sha256 header.s=gen1 header.b=LmhH1OTH;
	arc=none smtp.remote-ip=195.113.20.16
Received: from nikam.ms.mff.cuni.cz (nikam.ms.mff.cuni.cz [195.113.20.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9257606A31F
	for <linux-pci@vger.kernel.org>; Sat,  5 Dec 2026 22:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9257606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucw.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucw.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ucw.cz header.i=@ucw.cz header.a=rsa-sha256 header.s=gen1 header.b=LmhH1OTH
Received: by nikam.ms.mff.cuni.cz (Postfix, from userid 2587)
	id C125B2802C6; Sat, 05 Dec 2026 23:44:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ucw.cz; s=gen1;
	t=1796510669;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Q3Ks1QDaalMbUz3c4OmSEewLbJIdMqgbVWyc0xiSoCU=;
	b=LmhH1OTH9H8LkJQfKJRZLPFeKOMkm155KGhGSZq929sdM/E9M8+eymvDTUM/Tdvw8ordcu
	TXRh2RYSBQnr9RcvIywVdapqHxpcJuCNK1U4OaYyiPyW/fazULqkUhsDst6ZcxyDMbEVEE
	7xNPvIAh/ksHSLaIkcDXUctLxR64AUY=
Date: Sat, 5 Dec 2026 23:44:29 +0100
From: Martin =?utf-8?B?TWFyZcWh?= <mj@ucw.cz>
To: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
Cc: Filip =?utf-8?B?xaB0xJtkcm9uc2vDvQ==?= <p@regnarg.cz>,
	linux-pci@vger.kernel.org
Subject: Re: [PATCH] libpci: Add new direct HW access method intel-conf1-ext
Message-ID: <mj+md-20261205.224349.31640.nikam@ucw.cz>
References: <mj+md-20261110.152044.70145.albireo@ucw.cz>
 <20261110160806.10142-1-pali@kernel.org>
 <mj+md-20261110.170232.70166.nikam@ucw.cz>
 <20261205215844.6gtruopdhm4bqdh6@pali>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205215844.6gtruopdhm4bqdh6@pali>

Hi!

> Seems that it was not applied or published into git repo yet.

Sorry, it was only in my primary repo and not pushed into the
public one. It's there now.

				Martin
