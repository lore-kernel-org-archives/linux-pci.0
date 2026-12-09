Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848473;
	b=X7r+ZlMeXGHDS7qcPNyTkyeIat+kKtopThot4dJrvo9z0n2rKAzo1RdP6ZsVI3P45yQ2
	 QV+g6EhAk6viMQ57FqwKSj3bWnjstShfuln3rBbpx2gArYu/Qw+FkK43uhhLFBKkoL/1B
	 iXGwFyiwlwryHQA/+r0yYaY5BMdpCaXnpXA7HnoEYzCOZt0oGvLr3bRD3ksc1VMnuOzTZ
	 dvY3n5RSMXsYneUZHRnY7gYGD2avht8m+C7Ehgp5kasXIFEnNxj46R8NbgLfi7IifFmWz
	 t1++QDQXNgRj4uMYVooBvkVXMxFckD5MTE2shFi/YFEpBOyWdjsL6K/COQNvoydVmbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848473;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Cc:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=5CqdZ4Jy4UqWxpp0FFfb02bjV/KjUG0QzF5ZWmmgPag=;
	b=Nl+oh44DsUq7IOZbUgXJ1UYoZm+MMI/oGW1pEvYdg+Tpl+qNRybmd27EmpqW4rBDbuXj
	 1wTOX1L5Ufw8tjiiaZLmkhm8mAUQ0/Z5Ty63Vf9NEMu1sVj1qK6UQaSU5alPre/Kwl3tN
	 kzpMP8JBVq4N7WUFVo2+fr7U5D8z1EEykHdQbSs3eFrTm7LPO3glirQPtx9CGjNQ+x/9l
	 MSPJrhX5AmYbLcWBPY+n72+VkwNTfzPlx4nrzIw8Px30za1gJC93pzMHasuQ+gvvcLUSC
	 aQTxvWCGnGEcYOk3bXYF7gLROSxY/qGL5WqzShz81naFNuXTRchipt/Rakq11+ctmkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=X2PHSyLN;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706FA606A6B2
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 20:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 706FA606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=X2PHSyLN
DKIM2-Signature:  i=1; m=1; t=1796848470;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXBjaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:V34oqqodhwUAr+eErwFQhfghJjsG
   /CY+n1IGhStH9HdBdze9uyJ9kjlRtOrm7YoFCfvioqOe6pT5ILy6uOiLZsSlCRXmFxcowxnGEN/
   oDh0IMcXDzPgCXkK4F60KAtv1ybJ/A75MH0fhBgHHy6Y9cVOkOphwplUwqNcVaaR0ogpnCXazUj
   dLZACata7LMKOt1DOzRnHrskL0ZP+a+DPhZT4X87PrhRAvwgtnSTSg7iLlMkPE4ihiJ07z6/5fg
   XtIm7ny91PG5ki7l7dTXu1g+8OPEfEJPLoWfDcNOfW7Z9D+T5ft/Tj4vZSn5XNuU1S6SPPCnjcB
   dEmMSE6kCpZn7g==;
Message-Instance:  m=1;
 h=sha256:
   ANJ2GKy1fqhVzXVsri0DEeuJPC7Pku4a4bSpaQBXWHY=:
   2atUzerI7zlfxcBjLVYm2+0J4QJtP91mQDZFukSaLGA=,
  sha512:
   gHobWQrOQ0czY06w/8rMzYdKJtVg9H07HgV+5N2cNS89s2yHfbIZbqBE53mtNBUyeI73AWlGk/KXRoqSzhjl+g==:
   SrKfPj20R/I5dyetlN8aT0NZ2nBXsUget+o/NOlJgcIfBGLVPQ3TLWSAm3mjBwO/6UyQJaM42kY6Aqxg8REHLg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796848423; x=1797453223; i=markus.elfring@web.de;
	bh=5CqdZ4Jy4UqWxpp0FFfb02bjV/KjUG0QzF5ZWmmgPag=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:Cc:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=X2PHSyLNqKCryr4lgATQSqle7803WbqmhWDHU+a+g4ZupxQVHYaWRJZy3hLBkRUm
	 2x99Mbv1mF59iWnPRxU+HhtLxJEbp8bRHVXQz3h6FmYuYtqtgRHq/z/WmM5IjjzbU
	 HzIm67SdZX6Vd7v2NVKbFSeqoAnxDEdajF9oU1R6RAo4qhnbAS7vVkQvKj7mApBi0
	 huynUVpf3on7tNldaT8YGGCt3aHZl2GANmDU/sQC6vNWEoGHIkAhTiphGP0ruk1mP
	 42CS/B3oR3r9zGjYDaFBdbTGMhr1kMOvN+qMpLAQubb9uIdlrwFUXEw3r9Qjwko24
	 9PCHc5Gb0TLtML1rvg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MNwjS-1xmR030qZE-00TgCN; Wed, 09
 Dec 2026 21:33:43 +0100
Message-ID: <1affc1df-a617-494d-9b6d-5b272305107a@web.de>
Date: Wed, 9 Dec 2026 21:33:29 +0100
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [v2] PCI: xilinx-nwl: Use devm_clk_get_enabled() in
 nwl_pcie_probe()
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 sashiko-reviews@lists.linux.dev, linux-pci@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 Bharat Kumar Gogada <bharat.kumar.gogada@xilinx.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>,
 Julia Lawall <julia.lawall@inria.fr>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Michal Simek <michal.simek@amd.com>, Rob Herring <robh@kernel.org>,
 Sean Anderson <sean.anderson@linux.dev>
References: <4d62f3cc-f1da-46ea-aab7-1c69770399b3@web.de>
 <sashiko-outbox-249989@kernel.org>
 <179683642954.82809.15500767727734023391.b4-reply@b4>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>,
 Florian Fainelli <f.fainelli@gmail.com>, Frank Li <Frank.Li@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>
In-Reply-To: <179683642954.82809.15500767727734023391.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:tU8LhcReWlBe5jB2kT2eV6MrfNXrVfdbBaMx74gSXDIa7tQIUKk
 U0k0bJoV066Uh3nrGG3VppeAVMSXSW8csQfvnVa8/RNBZx6zDaSg50syyQOysjG5xZu6hr4
 IQFgROVB6wENAUBa83lnGU59v3/REYsADeWRqmIZV8RFGQdUDZSJ9ApIz5ojdWbuHK8D5Iw
 XvV9bGhSHb05DnWTbU80Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:9tD9Bs/qq2g=;HB/GmDapXlArqciRfaLp2bWwGb9
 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
 9+eA/8coTHiOTLBn4CM3w=

>> Thank you for your contribution! Sashiko AI review found 3 potential
>> issues to consider:
>> - [Low] PCI: xilinx-nwl: commit message lacks rationale and prose
>>   formatting
>> - [Low] PCI: xilinx-nwl: unused clk field retained in struct nwl_pcie
>> - [Low] PCI: xilinx-nwl: dropped error log on clock failure in
>>   nwl_pcie_probe()
>=20
> All are valid comments.
How should mentioned development concerns be resolved accordingly
after integrated patch review suggestions?

1. Will it become helpful to indicate a desire for the avoidance
   of duplicate source code?

2. Is there a need to explain the view of an =E2=80=9Cunused field=E2=80=
=9D any further?
   May such a data structure member be converted to a local variable?

3. Would you insist on a corresponding error message?


Regards,
Markus
