Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563915;
	b=LXwd0GqkFlOpvJSCcAgsYGKyI34UmelCrLFe6S5X6v8TFSTH6Lb7T/1xucRptsPT+1GM
	 kkT9EVeYcm6nsBAKG8M1CpSw9pNq4TxouSq4KD/bSyBkt/bE32Q16eCzY73xJrqdOlsnS
	 csFGtA5+diLiWAVqQuJrFnqPEYMmYzZPQbfrIKbB6CUCpckFpEaeyB8kw7EkOVYxPOGT9
	 F5kThrIf68SrGOyM8Ydsylhtsr3lUgOY71usBIQzN2V3owv93qZMW0BfT5B84jEWxse7d
	 7lAYPDhxZdtB/bLsynavJ5V4bmjpbKgtqjyHMIyrDxwB/nP/CE2bZVIXDEeWSnkM1rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=326OtX6Ayua0/PqAnixbwGcS0Ie+fWbfsi7zcf7Xz9U=;
	b=rNnRK2Y8QSRQQUuEDsK8aLC9bGspdw0JdUx4AaNezGX38HTe/I7coNWlpTh66tsHiiCk
	 bpHBiEKQpZWw/fDWkyaZDXBp9j6uj2YPmrhpHAISWKBa7dEXu894r/6X6dlCp4jYRhhRh
	 f8Z8z3E+iLGsBsCDsRp0a3E/Yg53KXW/bUelGdPv3etDsA5YePkWHgzXskRRu1D9pDXR7
	 xvHPXwdG64v8nptptg9i1G+RvJTnWzzBd1SmwjOTVCx+N6AaFeA7M4KKddLHpbJA3bfBp
	 XvQ2/ZtFUhfI9r4dp8lZQcjS3bjrunR8rJppC/iR7N9S8HyQDgwar8A0UwJ2DpvjUCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HE7yL1Kl;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CC8606A31D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 03:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18CC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HE7yL1Kl
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3740705eec.0
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 19:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797563914; x=1798168714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=326OtX6Ayua0/PqAnixbwGcS0Ie+fWbfsi7zcf7Xz9U=;
        b=HE7yL1Kl4bXb4k0tajgnKWKpDN55qpF/k9yYdA1zkrLtP2IuL/TuswNGHHBng1CI4G
         3UGAYjuLXW5VaXrX0LcKTLcx5UGd2aXvMIaw1Mqv4SDL+R106lNZBP9YcBNO85HosbQG
         hOXYQRruB/WvkGpGuT1uCpQ26C3qgaDAIADTCA0MueymNTiGebpkLvc/FEaK7J5W0xXc
         Li7lQD6K90O7330RE6XnUmA1LZzDqJweaOoj1jIcBHI1upnI62bVprGE5e1uNn7+3dYA
         OmZAu5s5gxXyEpx+Kl0qDsQIrisIsswkZ6JG5BflLZz3dwEI594f8k69dJdYYQmZTBb6
         Lstw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563914; x=1798168714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=326OtX6Ayua0/PqAnixbwGcS0Ie+fWbfsi7zcf7Xz9U=;
        b=0VIkLqtOun6umpVLrI0AJ/e8h+Z5m4otSN8O2iCRL0OVvCbHNR713bh3CeN+K4+yRw
         Nz1iaYwQR3Fv7pNQjNUdBLhVcflp0q5vQO6bNqGMH+WfHPc44r7ATSIF0k9u5DRr66Dd
         /5v7IHVRQi77FfXg9YWo9DgiYAf0b3qYXTrs4DeB3pdRmfGTyQhNNamevL31gdTxnJyB
         13fyALzAf5qGbhsDwYEFC8p9NLhBm1ZrxRo9CqmPgmx6gutrc1kKQVI7k3fRRiqAJC9X
         9KWFzLR1h3flLWrvkIqbktrfmFvMY7vaDeTULP6I2twyOhkUZ+8pnLCBx7z75xqHsbHv
         jFZQ==
X-Forwarded-Encrypted: i=1; AL+hErGRsDDiohXs84cx5WzyxcsrWyFqYmTWkM2kw7qzgxLIN2TEW/q09vz0otFzfCxpBfjJHpLi+aCHaIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFd86HZrO3cJi+mpPvYKMalADb5hjXBu5El5X9a3IJ0Pv19qTx
	EwbpzYA1SCCxGYL3HWfyWh4pkYPdG97pWwboc6clHXuGaeY3bm0JfJM0
X-Gm-Gg: AZFdTZfXn7pE42ZH0vrynbLwss5xZ8rI2qaKyDR8hcPFev6eCF4Z6LuWttKoUeo3Aep
	02ouqgE1KR8CqCvlehZc7xOPNOsX6NvQ1vyxKDXMJgQ/8B87gyOyZYDZG5ViFBB+E+etewyHJEc
	c3xOXHvObZPNHv2X5hG8TPAbp5RGPMRQxWwGBWBXKXUjR60Zung5IJ8G69+vgLrdw2lTEBTb+qB
	/86A+EN7/BJMSLzKTP+m4mSDk5YXsOh3neeB8+v9Yku4sH2bZ7UGtYze59QBotdYJzLpcytHmDR
	1YvdT3Te384fqHiI8f4u2DXl1dP+2Ek+0f63fnlF4LdMT23U1W15zIQWuMV1fBE/ZrtuiOps1ZA
	2XEMmqO5kY+lh5vUGrUHp5nJypGX/J+k0cYQVcPsxASg28quusrJBcrC8ymXJlyaIllzX09K0Fx
	StbRKZ8SDgtJdpSeZ3KM4X2BgrC7U1HgHJNpZ+Onjj0nj9guWHzvkfzsggn/4//1t4WAJYqwz4y
	rV/mWZhmvcGmj07PYFL1rLNCWSf5qnfN2OOWmaFV6F8RL53ERdAwqGgcQt3ZAiITIknqq/j82hX
	NNRdmB/IkK4AjwYiLQY7jmi8ArGnGlRvL2n7HSn0OMg9mcG5XQeNT2nm7hpGARaGGYO7xnTYYC5
	V
X-Received: by 2002:a05:7300:510:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-38a725e319fmr5611229eec.17.1797563913995;
        Thu, 17 Dec 2026 19:18:33 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm27510098eec.13.2026.12.17.19.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:18:33 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yanghan Ye <yyh94306@gmail.com>
Subject: Re: [PATCH] PCI: mediatek-gen3: Fix inverted max-link-speed comparison
Date: Thu, 17 Dec 2026 19:18:28 -0800
Message-ID: <20261218031828.2719129-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217224103.GA2783223@bhelgaas>
References: <20261217224103.GA2783223@bhelgaas>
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

Thanks. I'll send a follow-up series to address these issues.
