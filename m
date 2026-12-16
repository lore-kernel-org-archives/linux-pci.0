Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447100;
	b=nCCe8VhtT4I+zvVY/XX61cHsjfuTYkeV71sdP6UJbS9V5h71VASaJfeYpLCg87x33r7h
	 RzvswdBXTmnDJFY9u/AZHCxYuWd8PJcy4lVsOsPABpFmMYPw/v0hvY2VPTWmpClI6USu2
	 JntNREV+lbBh6H0ZD8R655H9yxV8iyZ9H2SHFCM2pE3bzHZGlY846rEc9Mu4JELg7rxFi
	 I0cn3mWV1gZEvgiFWI5+WkYrp3ms4eNgmwxTka0bzY80gELIQNDhjxExGcKSDOql3zN+A
	 Xj4eW6TyfLXcy+/KLdgeWpCq4WDVnVXIAvydxcRlOtpT8oixm4HeUbF+UVBgtnrBhmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447100;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0ioR/V8O+9D/zcDmsq1Ic8cIYk+YQsTspWoGw5wP0z8=;
	b=xoAK1NciwxIxDmHoHW4JwhYsf8/NnFgMiQDanXvG5E5V05Hlbn7qrye9lUFq3KdYleZH
	 dMUmA7h2QAbYXs/ollFIX4hEKg8E5fCQuVxLUlJiXaNQD43KLdNxgzII7kCz0JydmpCoo
	 TRM6XcVVcUTg5iYleFW7ud+rAQGX3oHopovbW9L2vJC3dYqMPF6EcHrf/EtkZAq2aGorH
	 4MQxGIBkXRE/oiaVoStiTX5jSbyg31NJoDbH++H8zjpXy7yGjwg2fom1SLe2wJ/qqrv5v
	 fceTxcXy2hzcb5BB8UEBUut9EC7mgs0rB32B9yrt3zRZ1tuumdIG4HJRQFEmgTZdJDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=SwwQhA5E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.16
Received: from sender-op-o16.zoho.eu (sender-op-o16.zoho.eu [136.143.169.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2AA606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 18:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=SwwQhA5E
ARC-Seal: i=1; a=rsa-sha256; t=1797447088; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=Oak3DfbLKJOaYRmoTAYM81Gp6/WzYd6Igpn6Y8qOIz5nCNwgo7WD7vLG/gFSj1DWIMtyGdXhlRCSDOj06Ebi94DW+AmIq4c1rztdOLibDfA09cfB+NLEucwFHK8BnQHgRvk58UUeRUoIHHhZQwPv52w8Q90ktZ5+T2hEE4L+VgI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797447088; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=0ioR/V8O+9D/zcDmsq1Ic8cIYk+YQsTspWoGw5wP0z8=; 
	b=F4nHmZ9Msk/WhWLMs5grfa04RuwbqJsYpFimNNtrLZZFDHjM5ZnY8oL/yLBf6uIWcrEwcxNQUZGj+TDxoRMeA+a8W6u69Pxz/0WV7h+IwOOv52Y1sqzl3evghnVhfdYniZyD7360PTWJ9hDqBJxlxSizSR4UCk9G3wmnsB8KkNQ=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=SwwQhA5EVtWwi/3eKEe4BtxLnU714cW2O3/TJb2XHOZqs+6PIhEMyea/Xd9fogRg2QQWYZOUquRvFbQ8BaV8aNpVxGuH4gSyka2wRuDEA/RoIZxE3qxk6C6HNy9vwx1Ao6RPeAtVsoOXax7SHVyrfAoa20e+orltippsiljXAYs=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=0ioR/V8O+9D/zcDmsq1Ic8cIYk+YQsTspWoGw5wP0z8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797447085452193.11937382639883;
	Wed, 16 Dec 2026 19:51:25 +0100 (CET)
Date: Wed, 16 Dec 2026 20:51:24 +0200
From: Igor Velkov <iav@iav.lv>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org, iav@iav.lv
Subject: Re: [PATCH v2] PCI: rockchip-host: Fix hibernation with endpoints in D0
Message-ID: <20261216-203601-re-fb0395c0@iav.lv>
In-Reply-To: <4da56019-c0c9-4e2c-a365-e4ecabf1ac45@oss.qualcomm.com>
References: <20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv> <4da56019-c0c9-4e2c-a365-e4ecabf1ac45@oss.qualcomm.com>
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

On Wed, Dec 16, 2026 at 15:02 +0530, Krishna Chaitanya Chundru wrote:
> In hibernation case why can't we force device in to D3cold even when endpoint
> is in D0.

The PCI core does not put the endpoints into a low-power state on freeze
(pci_pm_freeze_noirq()), and thaw follows right away to write the image,
possibly to a disk behind this port; on Kobol Helios64 all SATA ports
are behind it. With the JMB585 there in D0 the link did not enter L2
after PME_Turn_Off, so powering the port down at freeze drops the link
from L0 just before the image is written.

After the image is written the system powers off; on restore,
restore_noirq powers the port down without checking the endpoint state
and brings it up as on resume.

> if we left the device in D0 as part of suspend, endpoint may still try to
> access host and can crash,

suspend_noirq returns before it touches the controller, so while the
port stays up the controller keeps its power and clocks. Firmware
suspend powers the port down as before. The restore teardown is the
exception; v3 keeps the chained INTx interrupt off across it.

> and in certain cases link itself might not come in
> resume.

If the port stayed up, resume_noirq returns early and the link is not
trained again. With the NVMe left in D0 under ASPM L1, 5 of 5
s2idle cycles resumed without an NVMe reset and the NVMe was readable
after each.

Igor
