Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238412;
	b=1f67m9J5nvh6tCTFziXubqvdVtvbcpOCWFwtVnx9Ftx24+n1TQU7W2GenKbw4Cz/ZYe+
	 nehh7Q9n7TuIMi802jn6qp8y7lEsOLTu5mMeoa8p9uHa73alf+OdKJf4zfr9u1QpbB8Tk
	 2RWaIdRjVKgpUo+ESkiiVWdObrX1KqyugvqowC8ABFtwBtUOYFtMojkLA/hloZNJYNlqA
	 bkB4XSHEDcYP3YWoi1wCIB/T1/o+Ha+HMPwLMHEujteoHkbrADksbYzO0MkOpHQ9I1XDd
	 pKpkM/QBV25XG+RENylhYWGBCvG/lC/ZhFh7+IfmbK4CYGGBCAfCqCaUVb8IuPpZAcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238412;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=euk0Zdifne5dHrovvwOt9JT9CZnLKc6+4XnqGZMQabU=;
	b=gNA7tX9IWJbOv1h4RZ1jTPfMq6Bez6Wrn063Aq18rsvKD0EsDq1++nULlSQcx5n+F3tV
	 59b/acyA+skvSv25SFGivV64wwqxq2OP9gIfVyZPgUmDFb5s2C31tqoizKzd2+hqC0mJS
	 x4QPnWn2K3w8tgUHtBXp4BpPyj3+pbiURDe9Rhu4WICpNfah8FGeH6PquTbgX93zjfOUV
	 OK0nUs7oSJrQMA4VMp2z8wGUkPmo2Og/9qOnNPcQiYzlt9DNFm+aGxRZbc0MT2wETqzvu
	 CINP1utbuNIQtNWqjg6vIlQFSCHoTkYjEegj40LhMRBknk4VPn5Mkou6+rCM0YdBMpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BzVc+6Nz;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1150F606A31D;
	Mon, 14 Dec 2026 08:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1150F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BzVc+6Nz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=euk0Zdifne5dHrovvwOt9JT9CZnLKc6+4XnqGZMQabU=; b=BzVc+6Nz21TCgCoB8T459vBSY5
	W3tm72mJSr5ZKZBpYCUBuBKwYljyZb32uRu2mUTBoZwa1BrA9a6BM/l/V8zX6eyn1sj4q2lNqhMCI
	aaklHIL+9QXDXF+d3SimsZDIGYnxf2RCPMuXMz6TcCZccyJtBZl07qaWS+bqzi/kGHhuxaaarxHa6
	jm9Jui5gLh24EKVN2y5Ikd/VrDxEXM14LRlG/vf1Df33mF6fu0j37zOAFcZ9wjmjXIFrWQsVjXVDl
	Yg32ch79FiMnbMMX9hgYRS2S36zikcJCgwCRnPTX5T2Bvdb30n5q6rO6S4AbuhcGoI1rtuUxiDB1d
	yl6KwYYw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1oJ-00000006lvl-214a;
	Mon, 14 Dec 2026 08:53:31 +0000
Date: Mon, 14 Dec 2026 00:53:31 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Emily Deng <Emily.Deng@amd.com>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	HaiJun Chang <hachang@amd.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI/IOV: export pci_vf_drivers_autoprobe()
Message-ID: <ax-ui-13HftRmL2_@infradead.org>
References: <20261211085901.1051266-1-Emily.Deng@amd.com>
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
In-Reply-To: <20261211085901.1051266-1-Emily.Deng@amd.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Fri, Dec 11, 2026 at 04:59:01PM +0800, Emily Deng wrote:
> Modular PF drivers that call pci_enable_sriov() need to clear the
> per-PF VF drivers_autoprobe flag first so newly created VFs are not
> bound by the host driver. The sriov_drivers_autoprobe sysfs attribute
> exposes the same flag to userspace, but an in-driver enable path cannot
> rely on that race.
> 
> pci_vf_drivers_autoprobe() already implements the update for built-in
> callers. Export it for loadable PF drivers.

Which isn't reviewable or acceptable unless included with the driver
changes to actually use it.

