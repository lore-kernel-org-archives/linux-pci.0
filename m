Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223374;
	b=cWJXGnpyCef/2TNrn0n3NiRnhJqu/2DTHHCxO8p9x49N0X1e9FJnU6ap1js3IliLWSv3
	 PGGtb/Ou0iUZkg6polXbTY/bWu1+3ITprECvWZ+J1s7Y1t6bUGs4klHZewcvpCmgO+p9P
	 lZ8hiP9z0uuqXUzWwpyXphIMi8rPYmQxnyF9n1Jhg5DIbPnhbJbAVztRxMkM/5dSlQoHN
	 tk8sz02vbAPXdCuONVQHmKMbklb1etDyQj7L35eDMN5bMRqQ1d+t0pwD/Uzpb1DHL9GUx
	 bcqsLgt1G/q2btnEpul3yRgrghd1rm9fLZXqrTShlgs1o15z55O0tuJrLi1BTSuaE7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aR1FRDuLcRlmnTRQl9VLNdUZD63Gc52kDdtU/47WBIE=;
	b=2fxFIZLHAK0b3jji3QneijAb3KEyuuypVGYoZsZXmiczNTN/dgPmIUjpeUQTg90ZpwWM
	 3FmzE6UqkKTXPcBD49AXuLsjwR/ktbXiFQNA6pMZ2iCOCHd5p0sAY6btcCF4MQySCa8LD
	 8TL3mof4TV06A+KNntdypKxKHqEj+JmeNU9NbG/oBiPN+gIDjz+uF3212CL08ZlqhoQFP
	 Fn43ElkbfMf59tkRQUPMfhtPicEGvrD1+ZNC0oevV2TMepk9CyZHCqsps+iGJz5NW6ntW
	 vjtuVb8m9p4ESRwvcehu7V50fEozcBpmXYPONklXjzBnw8nqF1xMLIYp7cgC5mY9ufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ua/Kk75P";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCC1606A327
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 14:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCC1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ua/Kk75P
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386c34f07ecso1319890eec.3
        for <linux-pci@vger.kernel.org>; Wed, 02 Dec 2026 06:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796223373; x=1796828173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aR1FRDuLcRlmnTRQl9VLNdUZD63Gc52kDdtU/47WBIE=;
        b=Ua/Kk75PN76+un2JTKlOMSgqhiuW1BvjIfc8NSEVzSOV/9twous5cekxAgWoy6Dans
         r0eQB1iwPTqbyp0jjeyILE04WlKEHVWRk8zflZXEaYr+2zU3Zxv0MMMiz9izARrnwpEo
         KBSfUp1OrvPDMmuqtAzqbHqTraQpbmlNPnUigVkq+Vpg8GvIu9N5BISbT2rZijft2Ko1
         RkQrdDaL1axDnf5hDbgnOYr9vZJDMmruzFxj/+d6VuMFQWNKZUQvMj1mIUBXBlws/i/o
         jzTCHcJGEK93WR4vgaKVOSJAcQu2PPRIfdPOpV8EBb/BW+KT/tT1wjfMbLXH6gO7i5MZ
         LJlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223373; x=1796828173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aR1FRDuLcRlmnTRQl9VLNdUZD63Gc52kDdtU/47WBIE=;
        b=vX5vPIaC4OP/iBSsLcx/qqib80HQzJxmFEXwSTMeexGdpbr6KMLByCBCTJ9KZXXXLA
         6x7MBly/mgzVNsHu/u6RzBiY/Es4934GXovP7314+db3NoWVEoOixpc1OPoJekhkf1NK
         ObdmJ2sCC5NpI66Nq2Zb2WbM2A57Nhsq4CBzvRBrE5ljpFmQkFGlPoIY3ssVbI1kyyIv
         ICYLkiYPndhRFttOkILhkcifCrK3GRmowKYJtIMNsWVwrLA1lioujNhRoS6TDlw4n+Vx
         eIASYe6kMVlI9HlFd0iPi+Yss1SpyRNt7pJ5yoUii2W1VQ58dQaahqipvdhctic9y3/9
         DmGQ==
X-Forwarded-Encrypted: i=1; AL+hErH/NcRQdvoLHmCeSb4c17o6b+4qsbU9OjSmXnXRgJfJNflIwM29yDZBMHn0DGrKSgq7lJNusCITtx8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eyBOHySIGNDsq9mj/b6N/6zJGL030zn76mPAMYWaSF8o0YMqO
	by+QXirOIwCw2bh7/DJqNCBTvedYmiI+YlNCh7HQcKWIlhIxlUS4UWm/
X-Gm-Gg: AZFdTZexZbtFpcmpnlVgLqFref1Tlp/9WjHEJH8nDJ5Gcu7vC17b1j3YYKp/O16sHe8
	x3gEKWOcRY2PYAxDk6SEdZHPEsnEHF/SV/dkZGmXPyzuGxpWjlwAYUh9xwAvgaff12n1lUe6NgI
	CH0cBDK0rIL4Ux9c/AkuaU8oANP7zRPVpF6kU+AZp5wyahxXlU5j1dkoy1aojIuhjvhwklnOhtD
	1c85t4rZSEXeJ0T3CtKq9CBLmEl2s8WTjOHVxF9pckbkRB+7aXvvjYXSNXCi8T0Vanp+qz3tAm0
	bOTFse8LFojFLiWm87tBE9OrW1byJj6an4CqAX8Kj/CFLg+QBCAQmc/D7enYcnAXiDCGERNvtpt
	o1UFLsLPRJyRrB/K0oGzunM2n7ZmAyBJ8bfxXa9n5ybqLT3ZckjbGBRtoFA+Phi2sM5DWOlyDSY
	fPAHeB7WfMPsrkzY+p4jL1I5aLjdFvTnEe9AVRbof0OaG3amkNFyNdk0pnY3N/ez+htAWhP3/E+
	OlvRGY/45TkAWlpL9BM8fEwhCNJRH7bJIuuxTz617DcD3Qvv5PhX38N4IvAX8M26Ux3+Q2MPMUV
	ZaF77tls8D27cjZB3HcLjjkr9VM7wJbVs6AaHCmRgKXfjVQPu4n/osJwpVV+t6GSl4LJweQfgLM
	k2DEe8/yHoTsa3TSWi+4TQ0vT+aQRXheJiAOtMUEVeE7J0xUonN4tBpZY0WnmEpJsYtrUFkMwNT
	p15Ejas3yhTxTwoRbeGDakcRd/Iq4oRDGS22+o08JRH0adQXk86RwGmAaHBSopqsYyfY9eDiRDp
	w==
X-Received: by 2002:a05:7022:7f12:b0:1b4:fc41:3b2f with SMTP id a92af1059eb24-1b5568a1b89mr56797152c88.2.1796223372675;
        Wed, 02 Dec 2026 06:56:12 -0800 (PST)
Received: from cachyos-aura ([2409:40f3:1401:f75f:3f:38d6:378a:6978])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm39791833c88.7.2026.12.02.06.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:56:12 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: Noemi Calonego <noemicalonego@live.com>
Cc: Nika Krasnova <nika@nikableh.moe>,
	Bjorn Helgaas <helgaas@kernel.org>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/PCI: Disable D3cold on Intel BE200 Wi-Fi on Lenovo IdeaPad Pro 5 14IAH10
Date: Wed,  2 Dec 2026 20:26:02 +0530
Message-ID: <20261202145602.33664-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DB9P251MB0572902832C0C070892362D3C14C2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM>
References: <20260722021321.68902-1-nika@nikableh.moe> <20261025145044.22228-1-navonjohnlukose@gmail.com> <DB9P251MB0572E2870CA997B8016F0E8DC14D2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM> <20261202060745.1395600-1-navonjohnlukose@gmail.com>  <DB9P251MB0572902832C0C070892362D3C14C2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM>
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

On Wed, 2 Dec 2026 10:01:12 +0000, Noemi Calonego wrote:
> Navon, you mentioned a possible issue with the WLRT reset line on the
> Yoga Pro 7 14IAH10. Do you think the same issue could be present on my
> IdeaPad Pro 5 14IAH10?

Probably. It is the same Arrow Lake-H platform with the same BE200,
the symptoms match, and d3cold_allowed=0 fixes it the same way, which
is what you would see if WLRT stays high while the slot is unpowered.
Your tables would show whether _OFF has the same gap. With

  sudo apt install acpica-tools
  sudo acpidump -b

you get one .dat file per table in the current directory. If you send
me dsdt.dat and the ssdt*.dat files, zipped, off-list, I can check the
BE200 root port's RTD3 _ON/_OFF and whether WLRT is handled there,
when I have time. The other tables are not needed; one of them (MSDM)
holds the Windows product key.

> I would ideally like to understand whether there is a way to fix the
> underlying ACPI/firmware issue rather than simply preventing the
> adapter from entering D3cold

If WLRT is the cause, the proper fix belongs in Lenovo's BIOS. Until
then, an SSDT override like the diff in my previous mail fixes it at
the ACPI level, and if your tables have the same shape I can adapt it
to them. As said there, it is risky, so the udev rule is the safer
choice.

Navon
