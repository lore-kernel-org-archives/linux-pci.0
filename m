Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833541;
	b=llsFJALQUrerjAgeoa8HcRJgtAKb0mjPRz7jXD6ONzmrzDMPNGQfMZ444XQkJXy4ZSlL
	 GjSVrp3KhHqC49I0PK+Uga05fKQLFOs9SfERZ6CXuLTycb/9C5z4dVDZiRhEDtmdqs94f
	 B17JnDj02CI9zgzzoY+6KJDvi6uilnlaOFJ2xcSmlixfFJHryZHX0j4e9vK9Rs1mtq3oh
	 LxLaigkCVjmqUCtHWTPsUeJC+7eg9VmHCfNFcMvGiYlplomD5j/X888dlOaDf33Y4n6dw
	 oBqIGR1R9SjmW/d1poJ+cJTryzz7Rh96bD4TE6527f29MSSqW4Zjw4JVaUzPw/2dA+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qZR5Kc69+HBGmmJwGEmypqqGN5dOxnz6WhqS9LE4hSE=;
	b=RI4XZFSV1ezRCw2C4q3Rl2BgVogo4Zya1znkFSAiwR1AVU585aOBNRtXtmogo9HnhC6+
	 v3OigWZOGC3n0EHZUzixZCs6PYiivMHbwIeRAi+DJ9gtkQQEARPUJfGThpi1i5uXoiLfQ
	 VkkokNvJFDxNwdm2zjpFlWH61jFd47/Ico1FZCZ3j6eQgXsuaJVFHTYAc53R1MmfQUaXV
	 1dujRaJ5BmrVgHVJ4uqRTGnAQ5c1v0RCJcmqicg7plgAAqzf2nKzc4hi2SdtI9E/QoRVR
	 DL0DknSC9dCuWJgjg59xRwJTFy7VthSyxqFULIGvt/5JrASzKbEC5oizRwvHhwGGH5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YhcIDdNk;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD8D606A32F
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 16:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD8D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YhcIDdNk
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4a85c656c58so751145fac.3
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 08:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796833540; x=1797438340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qZR5Kc69+HBGmmJwGEmypqqGN5dOxnz6WhqS9LE4hSE=;
        b=YhcIDdNkhEAT8sgoSkgFjqH3XfEIdO6DFlHM00poNEHWUTB2QkxqDO/u/kb9Ut9Djm
         DMdpyvW2OvOes7qalmVOrbFzrHdwKnt6pMyxTre/Ylw0cZGVwWK9qQ5iKnKKnc/d5uEi
         79PIOKzlgJu2Uz8rR8lBOlPi9z2pnWgQKplv1SmKIAZfOxnNakDAaA2fGjWf+Keiotn6
         waF+/htQQMym+yhDv830n1jLf98k3YvzQrZLg2lK7Od/ZJWo4ngx77AlUnDtyCFhJYk7
         QueAD0bJbFIs1KvfQ0im20tNpeGRXSx5oE2lRlQ+McnLr5P4QvxQ1/ZCRFmvqGHAsuhh
         3ivQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833540; x=1797438340;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qZR5Kc69+HBGmmJwGEmypqqGN5dOxnz6WhqS9LE4hSE=;
        b=h1Wmbp4bkA115WWF1bTs4rB+4yzkevIP6dcVORMM6559SsYzjZoUmaB5rvZUpaNaOr
         IA/+tNOgtrOmMIymjTho6NZmCmMa8pdsKSZWq+ji9+GpWkdbGCVDDW5wKf8p5jMp4J0e
         zUXln8NVhPrXKXM26r4Hf/7aIRRM+Hdh2/DVYul1AbcV3mvZQoiWi4MsTDr+PGnrqJ2C
         p3rMMk8yHzxvHsvl/bx3dYt6kqGlmDxedE7NdzlOSqk6RNznzG8XoHQyq5LTlAViVBmM
         hvOph3iVsgsH381As51sCUUHYUmvL/vXPEjYC8+qAkN+sG18c7jq4P0nr9dk5VVclo5u
         ZLdA==
X-Forwarded-Encrypted: i=1; AL+hErEYDwBqqJnMBQMrCqS1VKxgozvYf9MgXwLy5lbwhdyT3IE6JpgNZNWMJILsg0yaocaP7W4yylCvzf0=@vger.kernel.org
X-Gm-Message-State: APuU4Z97Ni41TusvK+gctImvPLHrRrtHhmjIn+W92fWs1tCQ08idriuB
	Yoo9uqWQwXnxRjkDPh/zSI4e16dv8c7hZfDg0ToP47e6A+tsq/E0KDBe8RDOxdLmJDE=
X-Gm-Gg: AZFdTZfyN27Rw3zyxuTTSNzznZjyCBNiIn3CrDAYJ7aay5kiSQjqniVKZyWsJnar1F3
	PyIws3MyumbdQtU/QtB7TbBhhTfWKot603+sLfazF4wWelrEniEDApkPy8mbXgxelYWfdQvHnjn
	pfNMzhwtqL4v0s1S2b2WxL14QteXmuoWZAMWIy9haUsYWOycHtu0Q4sKN7FIGNu32vLFgSZpJfH
	tqPjewt+T1MlPxh2RebcZ1phPghkw7s5myezSslPgXIooFpSTfniRBWRL7LU+8PMtxYLISuwH2P
	fLc8llxtzTkBOM4Q3UI7gRl9hb6Fx4xf1wvwzL1V/Wck07oYff97E2IEPrpsPQ1ZUSfrqCb4P9m
	CiNYUh8MPPGtmLM5ivTMGchSMNsb5LsIZI29BLO33euSQfIj7gBp/u7XABbfJ5J90X4leyViYvk
	sb6vu7j0O4Y7W6H7JGYIALRyRKP4bpOKsi24lvYZTMJVmym/6x3gIHjIPuGAx2uD85KuCZ8MUPE
	Kia3NGMLrSssGRLzpqX3AxrlWxW8lT6q45rrwUSFq9a+c0fdniGwg7Oplp8V8v5puh1iunAoIbM
	nVT28wEN2n9i431SFJ+BOJ+oA+dJnFM=
X-Received: by 2002:a05:6808:4705:b0:572:98b4:9c67 with SMTP id 5614622812f47-57f93f2653cmr2596222b6e.53.1796833540227;
        Wed, 09 Dec 2026 08:25:40 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609542dsm1928570b6e.12.2026.12.09.08.25.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:25:39 -0800 (PST)
Message-ID: <82563915-b13d-4846-85b7-34ff42833790@riscstar.com>
Date: Wed, 9 Dec 2026 10:25:38 -0600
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
Subject: Re: [PATCH v4 0/2] PCI: of: update endpoint ranges dynamically
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: bhelgaas@google.com, robh@google.com, krzk+dt@kernel.org,
 conor+dt@kernel.org, daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261105212412.591931-1-elder@riscstar.com>
 <axehCAXfsI3j_eNP@debian>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <axehCAXfsI3j_eNP@debian>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:18 AM, Manivannan Sadhasivam wrote:
> On Thu, Nov 05, 2026 at 03:24:10PM -0600, Alex Elder wrote:
>> This series fixes a bug in PCI devicetree handling code.
>>
>> If a PCI endpoint function is represented in devicetree, and it
>> implements a PCI endpoint bus, its ranges property must be created
>> dynamically.  This is because the PCI function's BAR addresses are
>> assigned during PCI enumeration, and a static ranges property cannot
>> assume a particular static BAR address matches what was assigned.
>>
>> The solution is to dynamically generate a ranges property for PCI
>> functions defined in devicetree that implement a PCI endpoint bus.
> 
> Irrespective of the binding comment I made, this series looks good to me.
> So FWIW,

And irrespective of Rob's comment, I will be updating the
binding to remove those double-spaces.  I'm going to send
a new version of this shortly.

If we can agree to defer updating "pci-ep-bus.yaml" (and/or
another file under Documentation maybe), I hope this series
is close to acceptable.

Thank you Mani.

					-Alex

> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> - Mani
> 

