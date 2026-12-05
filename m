Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796477617;
	b=EL9uBA/W2TD4vlFk+mHIXUSCfKpX9UwlDHQHMeOSCP1qJx+4gxUGkq/Lf8WqHszgFVfS
	 r9xm5RKtQevhMKVlbJ6S3PqycCWoznK58RlO+umunJ/y4onwxEn86CSV8dXQTjd03Wsuu
	 TbwtuqkaHT3dcvmx1+DaAEKrn4A/tLOpWC39oi2nJBth3cGCHbxqUIh2mKpSxRon9Tr23
	 C6NHozNVPpNXCdAW4IbYe2jKP4gRO1iy2PbtiOXkAylBTmo6Y5SQV52PDkqEOW1PxEc9P
	 EVj/FT+MucdYpvM6734L8nwXE36jsmXRs8LSRy2WI/uqaCXChjG8XHOQJ8QuLrbEAqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477617;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9NuaCt54ieQBtJIotZDQXwSy5/waO8zCdm4m0PGU0f4=;
	b=0dqDWFZZIoXme4cfP1KjtR+W1dUsFDAnOt/th1/QgWQH1xRaGlkttl27YB/E/WAXBtiX
	 Ojio9DNi+H1USbWEi/yAAMW9N24H9aIEafGKJU4ZuHV3DxX9psnY2RY6hFH/IaK+J6u7H
	 qE3F5ejKbtJ0lC4M00E23rbGNl6V2vMqKstfdoAyemygk4ebY+L09ih4ahwbYXQtJEudH
	 rYfE+3LySxHTcVpf06a7+NSNy+kfhfzywnt73FFnPs6qOQAGUWSFBkgk8S8Qi49vbYvR/
	 vzY8w87xsV4WGDk30XARgLEbj889RzBx8JCNQ6Hp+bkyCi8T+CyjDf23+7YYfA2uhyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF24F606A333;
	Sat,  5 Dec 2026 13:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF24F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id AC04310045C; Sat,  5 Dec 2026 14:33:33 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id CB110C0A51; Sat,  5 Dec 2026 14:30:11 +0100 (CET)
Date: Sat, 5 Dec 2026 14:30:11 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	Lee Jones <lee@kernel.org>, linux-pci@vger.kernel.org
Subject: Re: [PATCH v2 05/53] MIPS: PCI: xtalk-bridge: reassign slots whose
 devio window maps elsewhere
Message-ID: <axQR4-MH4W68dlRi@alpha.franken.de>
References: <cover.1791890466.git.kaloz@kernel.org>
 <c9b11207110efb9df3663aafed9fe900658b104b.1791890466.git.kaloz@kernel.org>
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
In-Reply-To: <c9b11207110efb9df3663aafed9fe900658b104b.1791890466.git.kaloz@kernel.org>

On Tue, Oct 13, 2026 at 03:16:25PM +0200, Imre Kaloz wrote:
> The PROM may point the devio window covering a BAR elsewhere. On an
> Octane, window 2 maps the IOC3 while the RAD1 BAR sits in it, so RAD1
> writes land in the IOC3. Reassign such slots like unconfigured ones.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/pci/pci-xtalk-bridge.c | 58 ++++++++++++++++++++++++++++++++
>  1 file changed, 58 insertions(+)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
