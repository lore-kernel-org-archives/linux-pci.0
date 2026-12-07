Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673762;
	b=UoDSjvAqr0Yc67Tgwf+YYLsnN13VnhoKw94fMWOAa8um9Say1qNAxa1/exCooTS+bNQH
	 zzqQu26oeXofMRqSeO5ZyhinzF0mM2sg/9lKDMU3xxZZtuQ+RcaAxhM65I4fHv1psVaW2
	 3UScnCeV/cIunnjnEplumap17Yy9cOqeckS5JWGdYczO0bD2oOLErXDIbQ7DzHQTxsb0c
	 6MUnP1a3fndb4xzoyUdG7B/jZvXTyekbrch6M5EstGNd/UV/Fp7vH65jQrwFZK6UiBB20
	 Qgl+52s7UpHZNzKIFTpPIzVFHzbtfE3aZwBfbhu5wSbZ5KsQghTqXIWaZOEsYBrSuYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673762;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ptfjfbZD0pYG0b5Z8QQn2znWJXnUA0nXmmnJcGxNIqk=;
	b=t4j8oDJMq/3rQOVmEfao+3K/VlXQBtj75xiCqW/pUm7sjrW4BK33jq3WmwazuKO0Q4Gi
	 DzyTG/bFUTnoGjGmY66ADKigAJatBtcRyhcXd458hsFBrng9YI04jwB/7RShtwlebdk4l
	 tW8DmzApRlYoexydVde7gUt8YkBprweOOwsM2ux/wWbqn5MpMyQoIjulDWtarE2Cp/LKi
	 dP8Y7RlArebsUXfsnpge2SKa0RmrB81uQczJyvHdiFSc5PnI2rR2hDx3WP5jaTujrjZjH
	 Vk+UAvYNLSM0zXSDhjauTL28nSYY12LYRwwmipNqv0Bwoyn6lcsdwD4XS4I9BDnKrJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=BqiAnCY3;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1F3606A33E
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 20:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D1F3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=BqiAnCY3
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id F3D4440E0232;
	Mon,  7 Dec 2026 20:02:39 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id pdDpx5kjMJLK; Mon,  7 Dec 2026 20:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796673756; bh=ptfjfbZD0pYG0b5Z8QQn2znWJXnUA0nXmmnJcGxNIqk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BqiAnCY3PHxmSkksRkxOnB7X027/mDEFZdAgpYSvwfSS7cHgMapOJihCmZWCTS/Em
	 U1AaH7DoT9redRTGmBmHeoMe4REqDQHSz5me6kp6/lviFQyY/YxX4cQV+ZenseHtFX
	 6478HW2UqFHdMA17MrWYG51MS5Js/SaMBNlU6ztsjV7g4sHBUeQMdXFc/Ammb/IE51
	 sHcN1jXSgsjIqFyl5/WyVSSYFH4uCIMpKIwv/rPiHyT1B7brVXEHWH9F6epEI4X4AY
	 +0cjxtSwJaSDylEmY07ggLZXiJt/9Okz52kKm55DWlHboEQ+e98FWXphD8n/R0fKxj
	 tf6me4tO55gmy2e99t1RfRbad6SrX5OHZZXlW+x7IwhVF8eQH7FHVCBPrNt8/1eBax
	 7dZTe7jAkO9RBM9qmPq9lSgJoF4+VZUgPbxIW6RDn8zFLjDChvgqOayVPzVHQyG8ot
	 xn3xYQs0Z6ifjbIukg2ix9OQDyn8h/jC5DrSMYsgSaTv4zWHHmXD9aeOdexHgDhvaY
	 lTzgKKHqyNO8A5Ir4eGF5rlWPQiFWiWGM27AJe+GLtC9j8pn3EOflxewEDTckOdLWo
	 CsPBZj/b5uO51BbHX5F7qEMNRIbJYjHHNqcLPP1uBtMaoFvzWKnsNgJObQotdYxFK5
	 SFErIuSBjiRS3iPXoij7ZRnA=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 65EBE40E00B8;
	Mon,  7 Dec 2026 20:02:31 +0000 (UTC)
Date: Mon, 7 Dec 2026 12:02:28 -0800
From: Borislav Petkov <bp@alien8.de>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev,
	linux-pci@vger.kernel.org
Subject: Re: [pci:resource 23/31] drivers/edac/i82875p_edac.c:293:17: error:
 implicit declaration of function 'pci_bus_assign_resources'; did you mean
 'pci_bus_claim_resources'?
Message-ID: <20261207200228.GFaxcQ1N7j8ZvUXf_a@fat_crate.local>
References: <20261207190412.GEaxcDLNDmZzElB8H8@fat_crate.local>
 <20261207192950.GA1350264@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207192950.GA1350264@bhelgaas>

On Mon, Dec 07, 2026 at 01:29:50PM -0600, Bjorn Helgaas wrote:
> I didn't want to ask in case your tree is immutable, but if you do
> drop it, I can include it and the pci_bus_assign_resources() removal
> and we could be done with it.  Let me know if/when you do drop it.

Yeah, I have separate topic branches like tip and rebasing one branch with
3 patches in it is not such a big deal.

Anyway, patch is gone.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
