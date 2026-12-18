Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576738;
	b=HFOUTgetp9PyDlcSQpcC0Is/Af+c1AigsFUQUaKRDK3uKWnkDjPTpsI6JP5kih//L7jg
	 TZhnDLTxq0vmc2RqAL4tW1IKUxOKs5z2OslGEaT0xz3gTU3LVbZMDzpFxogkxgH7n9ddp
	 EnS81lbYENFy4/X3lFBD9RXcW9DcAd7UGyeHNWUm8w/T0R1qhnnIVmu8OH1ZrHbAajR1H
	 5bzwWD8tGYI4YINCeayoWbKBSl0d3nJcBeWhyomjYUiO49LxP107qPhG1PT8zVnmOqNuO
	 VOjdm7uoo1BHWsAboVbimx3vUF/rteXChv4Lve2OvejX2qr/PJI9YYqGWeLMg7ABkaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=q+jb2pta1GVoe3GzOkVBJgpHqCd9tMWaVBAVR03my4g=;
	b=1ljKrVje8WU4itG3E05LtnBEeoX2DZ5bTuNL9nGxFsyHVOxsqDn7dRjRACcz5eN/mGp5
	 P0StGJHIK/od0j1cW0UiZBSNSmmfhCf/1kcA5CYfO/pbTzLTuWrYiMtJHDooIz1L+HSd9
	 +IDo23N8pag+57lYc+FwdgRhWsClyTTd+zezUQ7kcBo/Kusq0QsEkPhi3vLKh8hXB5Wjb
	 QbxHSvyjXo3eSdxDedHReKhLHIZR+NQrYbQAwxB91R9YWndJ1N78lOBxlL0mY9V7V403y
	 IHULTfL3pcPilPPGYll3w20kHRTf2tLWBqAhqywoNAoScEwcmhMDxE+GIFAhkbwypLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cJbxXmNZ;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071D9606A32E
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 06:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071D9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cJbxXmNZ
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f146d5607aso49235ad.0
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 22:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797576737; x=1798181537; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q+jb2pta1GVoe3GzOkVBJgpHqCd9tMWaVBAVR03my4g=;
        b=cJbxXmNZoqBySpSKE1VzEv/Gr+i1c5zkYxhx206/AHhS2VFykc15JSdNjcnpwJivyk
         cAXHMjbCKNh0HVhKRkMm9qhjjLQr9rr8/kQRxkxVqdyEh++yTjPDwWCKzOrlhcrw97CL
         kNeU52XQIERaFT7+F/BCP0USS472qAuBJLNRKajBCf9qIiWkDYM9Gy5fMKWEJ/6zYBUY
         sXur3tcFooP2aHh1j6OlrhUL2YFrTJdlMZ85vH02zoGnt1DhdGjiHG7lyHoKjv9Pww9k
         n6Cw5xU6fkhEe36YozN6GJnz7DH1s9G7P5b/Mdq6lTfLafYgjMmdCfS4LkOApkb3Bor8
         YKvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576737; x=1798181537;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q+jb2pta1GVoe3GzOkVBJgpHqCd9tMWaVBAVR03my4g=;
        b=dY7AuBP70BGqVlFW+WgIxPgWEBJvmZAsl2crJWViLbfudcCrdXkLNrji8jfDDXEtep
         1KzIxTCJq5Jar5ltasabuvBYRdiVy8MbM7e9+zVm5nAUgU6HNpeSOFplGoYGOpTZgf+A
         0Td+gETILZE19h64RyOnEbNUIk/zUfbAilZOKoQhNJdw5Ge5UkgLZ2BP4YPGS+wqo+bC
         TJqCRhseTvGY8/4DJyU891H1rMdZfN42vO09XNbFhTI1Td5QegLUdYMZ4u3f9fL4js66
         UQJju0J0HaaUwSnEbsfHkAdVEVzSvholnUHVX2z60T8lbraHra2QjPCRAVBtrV6qM/d6
         dmfw==
X-Forwarded-Encrypted: i=1; AL+hErEHSEetDc2scMKrHuE5cBODEN4AF4LumeP88CpqwqYS4Nb1HOr4WtnCSIrZJ2rHYfHsOgYsAuS7Lek=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5cT0me8RF7VZ+Q0+s+5euuCxiRRQuj7VDu1V49K0QBJ5nhl7R
	qygW11G3wm2me9Jl6GSV4AjEBsOxVttAW364uM44WL7NWDhvKOJWWcwr5qNJzHz+LA==
X-Gm-Gg: AZFdTZez6gsCxS/Cp0Asmv1kzAbGdAs4XDLJkQwHfKiDEr6G9eLL5hT2cwGNLDr6t3z
	XNvsH0TAkJbG9RLXFmQffbn9ao6wlUBYVy84jtWxlVq5ca9YO0USS0kj1qlnLiDo3zEOihE6RF+
	vdJNwoyYT1zhfJcxM1vLgIZby0ibtyjRHSziMi+lR3gzRrF7FSE3+fnXT2M3+f5vGTl6GMFw3cC
	J3RBtc4jj0Nq2CgbVSfjr6bEqW58GR3q4wOtcg8DWds3Pa7/i8hbz8PCMYzV7KbvopXlCa0B4q2
	zzKJrRDlcfVFVZIsA/w/UWPDyDUmTtpYAMQxsZG9upjiRsrT1Rw3Lj4LxkHud+2/sxm/bxBfksR
	aUNazdLityyjk5MCSqFvHsVIgpWxpscGuOe4kTVoZaS5bm6Nj0MFDh6yTnxgOhbQYB3GNnCV+vx
	IOYN48ps4Fys1MpJg0759O/+iKTJx+dLbp9AKEjPUDmuRrkfjlbH7F26dQxJw/IVMGnbYOenrrL
	JyGEe1Jz9htB0vpviAYzcOvTvmstYBFetLIITfv1g/7iWZp63YKWs/vhGzmJyBTCGbigf7uNj8V
	IyOTohKzpdyuZDK1ZfXJzbs6EIgGQybYW60xxS+V02fT5yNaGeDCOwsWwIykSe8P5YSseg/6ylH
	efsH7RR4b+bHu
X-Received: by 2002:a17:903:196b:b0:2f1:b8a0:2230 with SMTP id d9443c01a7336-2f56d023e1emr891455ad.28.1797576736918;
        Thu, 17 Dec 2026 22:52:16 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc8213sm90527455ad.66.2026.12.17.22.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:52:16 -0800 (PST)
Date: Fri, 18 Dec 2026 06:52:07 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 09/18] selftests/liveupdate: Run tests in
 subdirectories from run-vmtests.sh
Message-ID: <ayTYF9vwUoVnH6BV@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-10-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-10-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:28PM +0000, David Matlack wrote:
> Make run-vmtests.sh also run every test defined by a
> <dir>/<test>.vmtest.sh file, so that tests in subdirectories can be
> added without changing the list of tests in run-vmtests.sh.
> 
> Replace slashes in test names with underscores when naming log files,
> since such test names include the subdirectory.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
