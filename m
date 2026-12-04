Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410292;
	b=XeezyVISuDk7LhOXFnDVWbrH8mhctFl0Za8tqRzlK+6YujLxfhaB7qxYZpE/A6uGPZf+
	 QxNW3+dzveTcdfk4V6FD9JBRQre1mlufS+gRcGCfmlJqooXaOt1NjXlSPTm9ECyjvI3xI
	 aY+ju5FCfUfjZAh11MzCB+eEx4u8HJsHsiTcVlsO3me0vDNmOPR9dqQSYk/ZlmHs0KlQl
	 L6s23j+oA9aEjoBOLQlD24SJ4mL8i06X9r9Kuxw7g6OzHeUEeQ8JICqevzqdj3f6k4faF
	 fPfNoKjXlrstozWO3vLmbjbp4wDH5ug3/9isQYZCcDmfdO/28cg15ayOrRIseaY5C2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410292;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Content-Transfer-Encoding:
	 From:Mime-Version:Subject:Date:Message-Id:References:Cc:In-Reply-To:
	 To:X-Mailer;
	bh=+sdtuj2H5fEM/tU1uJhBHWtACZg9Ssk1WQ41y2/SPxk=;
	b=YdcX3RNO2v2uVgKud3MWoHnMb/bs3ZxqK6hR5etlf/sNNB0qzhZwE0w02tbPRbt7/aKn
	 if5MLJRJajd6xIidUnHUWhelSvUvtxNiuHRHcBR2Z2tOSH/kdf7nILfHblkHUPgLxoe03
	 FglGhv7gTsja0Tm2aeg7lKS3JzXB9l5RzOuMGO1ZbIoW1Rz0ZR06+6gNpN3dGlFlz1S4i
	 vG4ZGAi5tDDBh54yV3pknvI4xkhSZEs6/BRYWTQpTORJiRGvhQCObia1I9OEaUPECykvw
	 fhbUneNMgKNgMflKFo11Bo62XNBBA3ecfqszYQ0D0sy03KjXEBltCHw/GA7Sch8FDMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hxOa0J0M;
	arc=none smtp.remote-ip=95.215.58.56
Received: from mta1.migadu.com (out-56.mta1.migadu.com [95.215.58.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F62606A32C
	for <linux-pci@vger.kernel.org>; Fri,  4 Dec 2026 18:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33F62606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hxOa0J0M
X-Envelope-To: linux-pci@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PJNEmn32tA59nRqLOEdvZZrPudSNoM7wQov/sGO9vfc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796410289; v=1; x=1797015089;
 b=hxOa0J0MZdfVOrycJx0ejo7FK65c2WpCNsMdFG24lBzY6nUbzB2BLOH6lsSVvqxrBbJOazJn
 UgwjJxVkncqKmnbXeTtiyCaXSlAjzW3iZEbEbPC4dnahPNUOwt0BSzuHH2+6/GQtPkhop2Q9mdu
 X0GpXbdvcIcFKafxoleX2IjE=
X-Envelope-To: linux-pci@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id c914a38758e8f9c5;
	Fri, 04 Dec 2026 18:51:28 +0000
X-Mizu-Trace-ID: c914a38758e8f9c5
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Aditya Garg <aditya.garg@linux.dev>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH 11/14] acpi: disable battery and adapter for x86 apple machines
Date: Sat, 5 Dec 2026 00:21:14 +0530
Message-Id: <B6359248-87E3-41D7-81B0-668D3A7E859E@linux.dev>
References: <axL1C-mnA4gNJNi6@ashevche-desk.local>
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
 Ihor Odainyi <pv4k@odayny.com>, Antoine Sidem <sidemantoine@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Len Brown <lenb@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Sven Peter <sven@kernel.org>,
 Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
 Guenter Roeck <linux@roeck-us.net>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>,
 =?utf-8?Q?Nuno_S=EF=BF=BD?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Hans de Goede <hansg@kernel.org>,
 =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Sebastian Reichel <sre@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>,
 Jarkko Sakkinen <jarkko@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
 Roberto Sassu <roberto.sassu@huawei.com>,
 Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
 Eric Snowberg <eric.snowberg@oracle.com>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
 linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-acpi@vger.kernel.org, linux-gpio@vger.kernel.org,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-hwmon@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev,
 platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-watchdog@vger.kernel.org,
 linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
 linux-security-module@vger.kernel.org
In-Reply-To: <axL1C-mnA4gNJNi6@ashevche-desk.local>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: iPad Mail (24B156)



> On 4 Dec 2026, at 10:45=E2=80=AFPM, Andy Shevchenko <andriy.shevchenko@int=
el.com> wrote:
>=20
> =EF=BB=BFOn Fri, Dec 04, 2026 at 08:26:48PM +0530, Aditya Garg wrote:
>>> On 04-Dec-26 07:38 PM, Andy Shevchenko wrote:
>>> On Fri, Dec 04, 2026 at 08:12:51AM -0500, Atharva Tiwari wrote:
>=20
> ...
>=20
>>>> +    if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
>>>> +            IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
>>>> +        return -ENODEV;
>>>=20
>>> This is a hack. And it's even indented wrongly.
>>=20
>> Do you have a better idea to avoid using duplicate devices?
>=20
> The commit message is poorly written to advice anything.
> It's unclear why we have duplicate drivers for the same ACPI HID to begin w=
ith.
> Can MAC case be enumerated differently? When the SMS driver is not compile=
d
> this one is still in use, why is it not a problem? So, there are many unas=
wered
> questions...

On Macs you can get battery and adapter stats using both ACPI and SMC. The S=
MC reported values are more reliable so we developed a driver for that. But i=
f we use that driver, Linux thinks there are 2 batteries, one from ACPI and o=
ther from SMC. So we need to disable it from ACPI.

One way is to simply check is the device is a Mac and disable ACPI permanent=
ly. Other way is check if SMC is compiled or not. If not, fall back to ACPI s=
o that we don't loose battery.

I understand the issue with commit messages. The author's native language is=
n't English so he is unable to communicate properly and thus is using AI to w=
rite the messages. I'll try and help him here.=
