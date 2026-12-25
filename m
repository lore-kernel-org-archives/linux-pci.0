Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798233225;
	b=Tb3944vvizcAo5FbKJDvIj30VnJy3nK3Q01O+PwPAZ6fJQsN+OYDDYsHoMLelKFuLHJS
	 SfNBFiODNXdoMeSvOodouHvLziHQMJCrPxFL4WaYK4RCaieGR6CoSo2byb7FB/N28RuTN
	 8aFzNvaqoor7YJ18Ht1o4zX3juoyShM8lcffYeGbQ96qB8lWB5buv4TM8DN+hRtVIDaZu
	 dkH92xrw8BZQI8SkceGN84eeGpnNvEFhLkXjo1NagJFG4Bc5/gvkVY6FR35vuubCTftua
	 kbpFyqeGxE49k3biEWxORM/ow17NpaUnBCn5cneDibOXVmOF29BBHBciycVDqLXVngA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798233225;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=MNSq4TzRUtm2kqvkLfkrYyEo5qKeOHUAsakNd0d8b+I=;
	b=QsaCysp6Ln+9kGYvj8CWCwF80XixUKjpVPmer4KyWQrFXMX944FH6pN8ukRz2d0eKtQb
	 3S+WwXYvDkj7CfFj0fZkAsAA5BPQLJ/39eRgAER10pIfir0vBSqm3vqMDRcLzZB8f7r0l
	 wDRs5oPhCQLXlAw1BU2JjMdOxQuQ2DZ66cVlNUfqmyFoi7xAMyVKZEKUKfhnMluKInUK1
	 gtRCwMyp6DUMC8hjOm+1hnJVZLukUU8xNGED02+C8aNkNBGSwLfDbo1W2dJYaovzu/CLx
	 CC+qfZ68541DmUgIoOGZEsZBchiN7eWuOkH1cSMJ6cXXm/V4R5lh0z7z3TaDTyRsEdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=MGnJ8Fgz;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DB5606A31A;
	Fri, 25 Dec 2026 21:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95DB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=MGnJ8Fgz
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jwz444WmKzKnSx;
	Fri, 25 Dec 2026 22:13:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798233220;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MNSq4TzRUtm2kqvkLfkrYyEo5qKeOHUAsakNd0d8b+I=;
	b=MGnJ8FgzZKLURd1H9QfBUd2VsAOLuAG4Tr3j8FoAUISqZ/Rn3k7KdZ4EATVUIL/raiHEvu
	DkEfVUPb075gyFdgxUPSwypyArmQh4v8qrO4J/UjsJwDTfLK1AFceh37N7Km/DIVps/gHY
	dryqI7HJSVVbZ7vE7hEDCR0swbG6woJcTBqmpZLjgdFLQABG8PWGSCra5PlSrrayh4NYYK
	FEQSgdWp6sTSjMOl8mP4913FXAWV2h1Dw4BMzFF00SFQmOcGjD3gHaLzthfGXwMIswOMz4
	gctKh72zWprirNx7T7CupM8PmVSto9zKKHzFmNVuPiXVhvkiLF6He/eWcUJJ+w==
Message-ID: <ce7aee95-474a-4c9c-ac25-b2dd2ee7c561@mailbox.org>
Date: Fri, 25 Dec 2026 22:13:34 +0100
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
Subject: Re: [PATCH 1/2] PCI: dwc: rcar-gen4: Replace pe_rst GPIO PERST with
 GPIO reset aux driver
To: Manivannan Sadhasivam <mani@kernel.org>, Koichiro Den <den@valinux.co.jp>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 linux-pci@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Alex Elder <elder@riscstar.com>, Arnd Bergmann <arnd@arndb.de>,
 Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Jingoo Han <jingoohan1@gmail.com>, Lorenzo Pieralisi
 <lpieralisi@kernel.org>, Magnus Damm <magnus.damm@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Randolph Lin <randolph@andestech.com>, Rob Herring <robh@kernel.org>,
 Sherry Sun <sherry.sun@nxp.com>, Siddharth Vadapalli <s-vadapalli@ti.com>,
 Vidya Sagar <vidyas@nvidia.com>, Vincent Guittot
 <vincent.guittot@linaro.org>, Wilfred Mallawa <wilfred.mallawa@wdc.com>,
 Xincheng Zhang <zhangxincheng@ultrarisc.com>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org
References: <20261028172133.20903-1-marek.vasut+renesas@mailbox.org>
 <18b4e960-caa1-48b0-a5aa-f3585274787d@mailbox.org>
 <auNPg8kAs2_O2_9R@ashevche-desk.local>
 <d71a988a-988e-4769-8966-0ca54eb00528@mailbox.org> <aywDS90g-zKpmVJW@z790sl>
 <ay0djXYytu6WOlRw@debian>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <ay0djXYytu6WOlRw@debian>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: 9hnoboh58jk1quhmihadk3m6dhk5yxm1
X-MBO-RS-ID: 8cd05e0d2ea61bdb1d6

On 12/24/26 2:27 PM, Manivannan Sadhasivam wrote:
> On Thu, Dec 24, 2026 at 02:40:58AM +0900, Koichiro Den wrote:
>> On Thu, Oct 29, 2026 at 05:19:35PM +0100, Marek Vasut wrote:
>>> On 10/29/26 2:52 PM, Andy Shevchenko wrote:
>>>> On Wed, Oct 28, 2026 at 06:27:36PM +0100, Marek Vasut wrote:
>>>>> On 10/28/26 6:21 PM, Marek Vasut wrote:
>>>>
>>>> [...]
>>>>
>>>>> Bartosz, alternatively, I wonder if there is any way to request the
>>>>> reset-gpios as reset controller reset here already. That might be even
>>>>> cleaner, but I don't think there is anything like
>>>>> devm_reset_control_bulk_get_optional_exclusive_and_also_request_the_gpio_reset()
>>>>> or devm_reset_control_get_optional_exclusive_gpio_reset() . Maybe something
>>>>> like that could be added to the reset subsystem instead ?
>>>>
>>>> It's already there, if I'm not mistaken, one describes reset-gpios in DT,
>>>> and reset-gpio driver takes care of this.
>>> That part works fine, but please see the DT snippets in the patch, I have
>>> both resets/reset-names and reset-gpios DT properties in the same DT node.
>>> That is why I need this crutch.
>>
>> Hi Marek,
>>
>> I just wonder if it would also make sense at this point to move 'reset-gpios' to
>> the Root Port node in R-Car Gen4 DTs, following 1af156149d9a. With PERST# as the
>> only reset described in the Root Port node, I think the "crutch" would no longer
>> be necessary.
>> We would need to fall back to the host bridge GPIO for old DTs (somewhat similar
>> to 250eea5c06f5?), but we could still drop dw_pcie::pe_rst in favor of something
>> like rcar_gen4_pcie::legacy_perst_gpio.
>> Please correct me if I'm missing something.
>>
> 
> +1 for switching to Root Port binding.
Don't we have to support older DTs ? I think we cannot get rid of that 
crutch.

(sorry for my slow reply, I am still flooded by emails)
