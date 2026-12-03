Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284774;
	b=ir3VPFHSvoJM6K4dP7cB3Bwf9fwqYZnj9BRZkfi5tJoR7N9ZDS3l7e5/2vsYnt2gL4fr
	 5IgTw0n2mrB3t3xXts9uTg50weNNeJDtupmEFCgRizB5KF7WtatvSqVDQm59OYC7V6Rzu
	 qCg0oxhxiwF+UHX+vWs+A1BaNaxaaLSdymjL+8NtaUo1o7DmVAPua0FUSVgda5z76NbuP
	 zkaoo0ruxEtfphZjs8oGZulldJaK+cl8/c+rhSq/esCG/3Ojvt7uTakeH6Xj1YCo0O/TR
	 Xw/Pszc3autECj1yxZ3bjy1pH3J69nQOPu3X6m7ouvenEfc6FDn5YM82ARpI27aTdHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284774;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VokGimzoD311fXv+6ffyqUl86Juvdwv1g5n0o4FId+A=;
	b=xvvkQ9l3TYFaxrQBUDwvETHpBnCLT+t3TlvXSNDev045j0v851Teyr94h2EJ9Oe12/Ad
	 32dn63xT30Aa3gaJMIBDaUc3SEz9wirYZbDH9Cy74EKVLaDWeFiyrcP02BJxfh3+T7Skt
	 4HeXIgpqfC+pjLeudwU0b2XngMrE14B6gPei++d6hMcVhLeVhPgJyhdy5I6prnHW+IPJM
	 vo3AoXJVIucTmqWjxL34nYW5DPg7xWvyBgbTLUkSECzQS5M3Ue7mAzME5YTlaYwi7Rodv
	 dCZ1bTpt8b0pX50eFbuS2ORTFscfDvZW2bu38hdc6OrAazmdo524mFlu3MUgVHElovg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7870A606A32F;
	Thu,  3 Dec 2026 07:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7870A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1982968BFE; Thu,  3 Dec 2026 08:59:28 +0100 (CET)
Date: Thu, 3 Dec 2026 08:59:27 +0100
From: Christoph Hellwig <hch@lst.de>
To: moncef.mechri@gmail.com
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	Mario Limonciello <mario.limonciello@amd.com>,
	linux-pci@vger.kernel.org
Subject: Re: [PATCH v2] nvme-pci: Ignore StorageD3Enable on Dell XPS 13 7390
Message-ID: <20261203075927.GA29002@lst.de>
References: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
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
In-Reply-To: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Assuming we don't get any feedback that implicies this should be keyed
off the PCH:

Reviewed-by: Christoph Hellwig <hch@lst.de>
