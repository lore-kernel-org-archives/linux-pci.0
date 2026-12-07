Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.13.118.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609403;
	b=axbmnikuz40I0jWPJeydTEgDLK67MrRQaa9XCIurHhYRj/sbkJTZTyex1VjQBBsGJQ42
	 OFjwauk3rx9cKkmAhikzSauwBkJaDKgi/dNLZR7g4bEPnuw8aVM9fZG2osOH0CbF0l/WZ
	 UBY3/eK4b2T4b7Pa82bfZPN1Eow28zmcaW98quxum9ReKZYgRLqTSkDuS27nZFCV08kJU
	 lC365vEiLvOTp/LcNDHTUxqKkegFuD9a69pOPNkmL3p3in80A5116dm7l75tDpObd+t1P
	 Jruflo2Wi6E31xmSvmik4sddQ8jWnROvd1nAZdbiKiwyPRha2Scvf+NcoKUxDPBSkxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609403;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:X-DNSRBL:
	 X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=XeeemykT/sy2Ubo2WpwQ9AARYKBxHRGX+oTVboxm6Bo=;
	b=sB7BfmuFb1Qwu7u4HxFqL2Cx30uTGGbap7iYln4Pom54TrpDU9oBxYEXTYo4ZdANsGP0
	 mZnmYkb4X+M+2Y+C5QAv3wj3KynfMMTdOWqWKKQW4uAnvKVTq/zhPeHIajyDaL3AGqWdz
	 +jzDmj6SJ6pdOVqvnvX6vDRKkxSgylaxYVq60Nqsj54fW3OJ/69BV8CFmA/VGsJou2fKy
	 RVYUZen7Z/b8jC/AXSAroJKUveyB4N980+J2g+csReeNqE4pBQMg9wYtQq+/LItykBgM4
	 T0I2E8PeYjG7mVxK4A5UfJ3Kx0Y9OrNwaFdcfj7FjRz0iKPjCI3TR042LYRFVQAyF1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=asrmicro.com;
	spf=pass smtp.mailfrom=asrmicro.com;
	arc=none smtp.remote-ip=210.13.118.86
Received: from spam.asrmicro.com (asrmicro.com [210.13.118.86])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AC7606A31F;
	Mon,  7 Dec 2026 02:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59AC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=asrmicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asrmicro.com
Received: from sh-exch01.asrmicro.com (sh-exch01.asrmicro.com [10.1.24.97])
	by spam.asrmicro.com with ESMTPS id 6B729OOl000126
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 10:09:24 +0800 (GMT-8)
	(envelope-from xianhutan@asrmicro.com)
Received: from asrmicro.com (10.26.130.183) by sh-exch01.asrmicro.com
 (10.1.24.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_RSA_WITH_AES_128_CBC_SHA) id 15.2.1748.39; Mon, 7 Dec 2026
 10:09:25 +0800
From: <xianhutan@asrmicro.com>
To: Bjorn Helgaas <helgaas@kernel.org>
CC: Xianhu Tan <xianhutan@asrmicro.com>, <linux-pci@vger.kernel.org>,
        <bhelgaas@google.com>, <lukas@wunner.de>,
        <linux-kernel@vger.kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>
Subject: Re: [PATCH v2] PCI/PM: Reject invalid PMCSR when checking PME status
Date: Mon, 7 Dec 2026 10:09:22 +0800
Message-ID: <20261207020922.1563835-1-xianhutan@asrmicro.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206000451.GA1174821@bhelgaas>
References: <20261202062959.3519241-1-xianhutan@asrmicro.com> <20261206000451.GA1174821@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: sh-exch01.asrmicro.com (10.1.24.97) To
 sh-exch01.asrmicro.com (10.1.24.97)
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:spam.asrmicro.com 6B729OOl000126

From: Xianhu Tan <xianhutan@asrmicro.com>=0D

Hi Bjorn,=0D
=0D
Thanks for taking a look.  Replies inline.=0D
=0D
> What is the affected platform and why is it relevant?  And why is L1=0D
> relevant?  I thought L1 should be a hardware concern, not something=0D
> software needs to worry about.=0D
=0D
There is no platform-specific quirk to describe here.  The failure is=0D
generic: a failed config read returns all ones, and since bit 15 of=0D
PMCSR is PME_STATUS, the core used to mistake 0xffff for an asserted=0D
PME and trigger a spurious runtime resume.  I shouldn't have attributed=0D
it to D3hot or L1 -- L1 is a link power state that software does not=0D
need to care about, since any configuration access brings the link back=0D
to L0.=0D
=0D
> Reading config space, including PMCSR, while in D3hot is supposed to=0D
> work, isn't it?=0D
=0D
Yes, it is.  D3hot keeps config space accessible; the 0xffff read just=0D
means the device or its upstream bridge was inaccessible at that=0D
moment, not that the device was in D3hot.  My commit log wording was=0D
misleading.=0D
=0D
> I do agree that we shouldn't interpret a 0xffff value from PMCSR as=0D
> having PME_STATUS set, because 0xffff is not a valid value for that=0D
> register, so the patch itself seems fine to me.=0D
=0D
Thanks for confirming.=0D
=0D
> I guess I'm only probing for whether there's something special about=0D
> some platform.  If not, maybe we can trim down the commit log a bit.=0D
=0D
Agreed.  I've trimmed the commit log to say just that and will follow up=0D
with a v3 carrying the updated log.=0D
=0D
Thanks,=0D
Xianhu=0D
=0D
