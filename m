Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796477620;
	b=i3nzWCwO9ZMBBly5f3bTFrgUwyFA6FSF8Ci/uVijL/oSFqNZz0yMmXcAVqvvQL4AIAbQ
	 EYdv7Z1IDnOjB3SBopf4R2FZXh67Tub5umOiMXVr8z3siUP80ES+HAK1gNYAygkfvN/LF
	 eOyq4lFU5838Add6+kbsNBlRgPBSmcmNTwsoj8YbBtVIP/aPFvtCcPrJHLL8+2Xfc5+6p
	 QebbvKg3OmLohxco1cWkfyYz1bs0KuebWmAUd5e8fQZMTExqcxtV+3w6SExWq9zVsM/Gx
	 1CKzvmTPJROxmynqRLM0vu/pAh3o47JRBrbk9iPzJFze2vpla+V1E/wjvOwR+JzkohQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477620;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Mt9onZwNqwRAbSSt6/2ZjBsl9SCL/JW7QhqPeq80gms=;
	b=JESbhTV0fxmsZ3Stcb222lFLZ3jPlqCEF3XmiEBFx/Amr7T6ru4vopf7g4Q1CXNbWTuB
	 Sg+kwiNm4zY4u4w9ihfJuhgCZSkEEgXB7akTzWHrBLzEWi0djM+y5ZoQXZI/Iy4nJvpm+
	 F37mUxsTYCdsDo7RBMLVNRU+lFDyIJzK34RAe2jkjkBaJG0eIdUyKk3op8J80cqGtIaCu
	 iaVtxZuluauoElF+34w4e5DvMQE/sBudgXrbuB2C27hXJQFGtPZ3Z3hQQWLCJHPSI7DdA
	 YTODsXBpuULEkWlnpFaERO3HSkPEccqthqhTOdHi6V8xphy2VE3A1r0rG0kPy9RAdCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2517C60A2602;
	Sat,  5 Dec 2026 13:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2517C60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id D7EDB100496; Sat,  5 Dec 2026 14:33:33 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 99F7DC0838; Sat,  5 Dec 2026 14:28:47 +0100 (CET)
Date: Sat, 5 Dec 2026 14:28:47 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	Lee Jones <lee@kernel.org>, linux-pci@vger.kernel.org
Subject: Re: [PATCH v2 02/53] MIPS: PCI: xtalk-bridge: assign slots the PROM
 leaves unconfigured
Message-ID: <axQRj5dcdPKLI8XH@alpha.franken.de>
References: <cover.1791890466.git.kaloz@kernel.org>
 <938cb58f1db3a1272aff33a4d70ead1f711017ee.1791890466.git.kaloz@kernel.org>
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
In-Reply-To: <938cb58f1db3a1272aff33a4d70ead1f711017ee.1791890466.git.kaloz@kernel.org>

On Tue, Oct 13, 2026 at 03:16:22PM +0200, Imre Kaloz wrote:
> The PROM leaves some slots unassigned, such as an LSI SAS1064 or the bus
> behind a PCI-to-PCI bridge, so their drivers cannot bind.  Map their devio
> windows, borrowing an empty slot's for I/O when memory takes their own.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/pci/pci-xtalk-bridge.c | 192 +++++++++++++++++++++++++++++++
>  1 file changed, 192 insertions(+)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
