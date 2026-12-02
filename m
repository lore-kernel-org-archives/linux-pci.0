Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226942;
	b=gT6scu2dIlfb7ib3WlGXXYd96R7df8V33M2rYVx0IKRyDqIdfew23sFxNbgrqb0nKcRb
	 FZM9IiPDpbt+f5tIUKXv8NfDKJebX9hW3XmRYR7HaE+ZsWDo63XC7oS2PlonF1J8zrl96
	 vgbylll01dXcCspaeFi0OgNi89sLuO02yoFyifJsw1fx2oWes91qSB7EA28GpNmPtCIQb
	 2HrAigLntqUE5qusUEi49vfQDnt8rXCiwRU6QO+HjqBP9KDJv7T+fC8Jrmh9MaahaFZQj
	 Su4W5Bc8fqL4uejaM47sVIeCXyRVQqtXzgv9iar5OygDii+bR7rFnYIglRXv+85vIpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/P60rKwtYTGfrePOpYksp1p+1EDetYzPPs3Dph7JwY8=;
	b=tJViJnyXFdSHLeYTZqWIMFfCzEaSxU3KV4UYAjBGJYTd/uW374oKE42Y4O5UcXV2fwgl
	 KBSX7OEOXMm33JBOnUWBfFO+xOqTfpdVxjD3c4qH9dcvQHb70mwsoF79TvHkmKCOgk6vT
	 3iL8Uk1v7L7MlTqqylCthE9qVn0cpZPSPKsyKxrKkQzW164vIXCIIVrsCTK/mO+mYtzfm
	 EymS5rdjNoJ0wwvc3CrJyP2vK0GvOfE5GJf00I3+ljRgMkkisQ/OOSyjnNOMJgH9FDVv6
	 8FMMUOsEvZ0WJFfdBxdHE0eAZ1xosHwQZL9DX0Z3ez6n/FfqErcObJ8rUmBXtmDKaAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=R9oRAkBP;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF85606A322
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 15:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF85606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=R9oRAkBP
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9215934a14cso112878206d6.0
        for <linux-pci@vger.kernel.org>; Wed, 02 Dec 2026 07:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796226940; x=1796831740; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/P60rKwtYTGfrePOpYksp1p+1EDetYzPPs3Dph7JwY8=;
        b=R9oRAkBPv/ZCVrWQWQM7mYEphdg5Vos4jrw/s9O3JhUV3u6e6MqKqlwgGSoUBe80It
         P8CagnWbOp8LwpI3F1+K8l75tTgshIVjZTqXK7AbxUK6Tlgi/Nedn6hM4Zv02/b6LC1E
         rZIyQRpPh6CpnupqNilnHe70c4twF6GkecY4uXPcbtPS+g6/JXg6she7gjqTAy3RqSWT
         9MIqatc7OFKFgSOqzHmcRPQktKVeu6bXuLTSlQRutyXLNsXXOW3yZrW8PP38mzNqSI8s
         xDO9XXfK6STDlu0i5Hj/8z+S51gdNBVVQD6+2bkh2DvXTE6pFyrJ/JuaUGuSmxghJtry
         /0Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226940; x=1796831740;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/P60rKwtYTGfrePOpYksp1p+1EDetYzPPs3Dph7JwY8=;
        b=lR6PcjRgOiX2L8zCxyCnOqJFljbB5NkteHpGcEcsFtT/d7nsPim733z65FEw3GtRvd
         vaZIqRY5zqM4mZgA9DSCpLR0Nt++KVYrZAkyklAUprgn3n5PJO01C8eem/RfnDzMpIhj
         +wl6C48DVPf44NTsOdmTJtjzsS9A5djNY9vuBje67p8uPp2oSeB7hcRy2qB2pyZN8/Go
         1LaqcXeM04aWtC5zXbVoikc6TG/Hf0use8H7OCDwcfEEz4VC59S9xqF6RERmEB1jsh3P
         5wtoOaPAiscyUf9G/ZDPJUMmTqPoyaXji2B6M0sM/IXqqV6HoVvAuBTr0XHLlZua3XZ9
         WInw==
X-Forwarded-Encrypted: i=1; AL+hErGMOrgA7IVevfQv89dtU9d/BjRyaq/+bf33VhATskSK6WJO/6awp94SbfIPjFc2+0lGDiKHCU32RWc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GsbEkfyMEHbKG/P/9NBvXDHdgxbb/mvVLxSj2gJ2mZm6E9Rdg
	TLWIiSmFW1WtmpKERMMM5iPJpO0EEJ/isZr7cMYMsk5YrhIeeQ1ISbvg28rZg002KwA=
X-Gm-Gg: AZFdTZcIsQlsLJIaiEnN8ESAKtQeaUpG44jUhRh1tAz3papiNrC8TfU7rxUWcQ3bCtF
	gUny/VKMuraMY2PjEWgB9XJGMdBIAIvdKHhfUfB7w71E1O5M5qrzTfloxSp9GN0Rj7A0MUBCQvh
	4O/Dp0Nni22/+1eatKhplf+3tlWK35RYY8KqtK814UI46+Tz0toqE4I3pAguHoSqS4/Siu0jKr9
	TtzCn0PNM7I9+k9QC1Apir3v6gCIJs/IFtCiogpurNwA6cKF+jpO9OalVSsGiu4QIM2t+ATCtyh
	pJ8/w26TC2yAC7EIl5+7DooPXbFsuBqY/QCx90Grg1LWr4nmbyvAlPIGibKGyd4DEqO4ga5jAhB
	/alTZNIM2S2ZaskZo6HlGaeMkLDlY4OKpPHvPzaNgZN4BhYkKgPzZNDirIf0jMYfc/6X9epp/rU
	td4yWcOdo/U7vlS7sE3q9vONqC9VZR7ALitY8zxSRdUWKT1aoBKu5qZCIAMVLMs+gMDRwua2KVV
	tTd5tFSXLAWjP4Ye+acDTTT34Q1uIVyfVWbigL7xHARpFyXypGvnBc3PeoDuqb+zl20DIwLPuV6
	T9nM
X-Received: by 2002:a05:6214:3216:b0:921:1042:c47b with SMTP id 6a1803df08f44-9213496c230mr827666736d6.1.1796226939986;
        Wed, 02 Dec 2026 07:55:39 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b456csm358415596d6.13.2026.12.02.07.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:55:39 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYmgE-00000003wPA-4BIW;
	Wed, 02 Dec 2026 11:55:39 -0400
Date: Wed, 2 Dec 2026 11:55:38 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	linux-coco@lists.linux.dev, Dan Williams <djbw@kernel.org>,
	Leon Romanovsky <leon@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	driver-core@lists.linux.dev, linux-pci@vger.kernel.org,
	kvm@vger.kernel.org, patches@lists.linux.dev,
	Dan Williams <dan.j.williams@intel.com>
Subject: Re: [PATCH v1 01/10] PCI/TSM: Report active IDE streams per host
 bridge
Message-ID: <20261202155538.GB919023@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-2-aneesh.kumar@kernel.org>
 <f377271d-353f-4c8e-94d5-98159a66ab28@amd.com>
 <20261124024842.GB9566@ziepe.ca>
 <yq5azeux9xxm.fsf@kernel.org>
 <1266b093-68e6-4b0f-82c7-0ba624c84189@amd.com>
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
In-Reply-To: <1266b093-68e6-4b0f-82c7-0ba624c84189@amd.com>

On Wed, Dec 02, 2026 at 04:39:54PM +1100, Alexey Kardashevskiy wrote:
> should be enough to get the picture of streams. I have a silly script for that:
> 
> https://github.com/AMDESE/linux-kvm/commit/d2f2e4780b427222003c9b6d4ec2772a53bef87e
> 
> So the sysfs is cure but not necessary and I'd think ctlv will
> report some of that at some point later on. Thanks,

Streams are a complicated thing overall, I don't know exactly what we
will do eventually.

A chardev thing to manage them is a possibility I guess, but I don't
have a good idea what it would look like right now.

Lets get through the basic spdm flows before we tackle more :(

Jason
