Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650646;
	b=sC8jn3Cedbc2E0Dw8E4IvhXYsGxUCKlEmk0ljHZoQaujdDg81lsm5+mW4qVlVXtiyExX
	 DhJA1s/EaTqldEifAkWH/EovZFhsf2xtye7nU8HYPVT3yyZXAEb24nqcPbxldczkHiYl2
	 PiBdEljM9BvofvFYc7LLn0hNSjyKprNLlAkq+un5BCdBCdF9+Oi01nnjad+vZxq4isQI3
	 GPeIDVDn/VgG8aU3jOjuSOy0WyKFArFasncLxguv9xAwdp28MucH6sc0H5ssu1EFHBCaS
	 y6Zkc8XVy20SQfh0RyqmOZ4igmX0RmugYmkDKY9dazvF656OkQIVod7UIBtcZBYVlvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
	b=KRhS4Wraq7s7Wl+4/RSlAaF3KU17wTkhqWBY871h1M69tjoR/Fc6r5kkLIOvr+uNK8KP
	 6QeTUI1534GExOizrRfA2G8pxHppKWC6OVNvilvAj+LW2eP1dQ3vmxP+77BVhU+nepcvb
	 j3KnS0Iu1HUfrz8kuERkIC84tXfgflVQDnqLqyf/Q1CQyXDZXHPwn3hIdjXQFwFerarhD
	 QnocORjqsjX94YsK6R4pP2u8l+zqgHqdbx43n5aKNn9rJ0jMTnkVzli4l/6qw6WtN8LNF
	 jWTUpt42V25nZttR/i1Dun9p5unTZq4Cl4pc/PBdQ5Q2kATO2t7z56xbZllNimBsHvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E00B606A324
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 13:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E00B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921365696d9so24287836d6.1
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 05:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796650645; x=1797255445; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=OQwqmSzNRI6EGk3/lrlLjN9cB21/ZR3w6zSdBvAyLME1LnHPGEG5nlf1qt+qdNqKJK
         sF/IrmfbZNJmDZP5zFJGNSMHa3SnVXq85j5ztEo7iWMnJbFDiNXH3PeHG0Xgr90s+fXT
         wKrm/xYly4Lt4c9aP/4KLfvaZ6Uq8T36HjaZ75F7RW5oS3gXnMaUOazi/WmgZ9Jck+c7
         aTOutFuh/aGXrbOB24rbKMS5ng49hpVHnLIK/RsWy8NoqsJO4nai15IG2sJ2eUA2XBRm
         0dFeZBd1EfgKvBggP++OyOhbyYkVAaHx9v5zaqfN9pMAwf73Qy6Ubsa+cfMFQlm5Rc9C
         YYmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650645; x=1797255445;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=XqcjmqFREBRg9JmUM2VIZBwtgFl0kxLlpfZPZizfY0J21Jz5qYp49JMk92HxDB6ArU
         Xreif7iCNn4yhbXWd3xXhbq9gq2cjR8ITuCq3WKaGl/2saMeVqLcqR5EaZq6leJYLZSG
         tQLEGQQT7kpTskILTpk/Jgw5AvdIi42DgWt+7QVVCejXKWXdoK23zhZPTeAiCRUB/6PE
         3CXwysQOeTB4GVESogeBUEJkECvpWhiOM3IvdGf9ox9hjCgu+Etjd5n/4EeaC6jBZUz3
         xWfIFZchxtlr23kfzDc1c/vd+KblsKZrT/NYvR3WIOamI0CgYu6gLQoWw9nh4cBNLcG8
         kXnQ==
X-Forwarded-Encrypted: i=1; AL+hErH6T/yYnFe43MnVYKJurmZnXJqJRtc+e3QJK4dmjsLGegh4aw8INqs23sUz99YHBrinrG736TMym1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAmuu7YlmF5NGdbgcSn8yaYl7K52tpLBQr6BrIaXU+H3Rar8aE
	qhqj8bcBzM+2YAQ2jfGXXiKxgyUrGFP2aHE3ZxtsKSPv5hOZA/tJRJ5rMihiIdoMGcA=
X-Gm-Gg: AZFdTZeAFNz4OBGdWdIZPx0eqORn/f7sZ13xoh6DIcCOCk5dZ1gpP5LbdtY2uw/1aWV
	+WJBgSRRE+dxjk4pe3MWglrkUa2gqN2K0M52OJ7JI9pi9eSacybxvNLvNT2bOZHj9R81IGxe2n9
	mYirbFSKv0nk10TN998IxrNg2XOHaJrxk5tbx5dnkCR/TxbJW3vZw2WkrS0TnbrOcJlBaBIJnVC
	9cxWE6kAqs4FXlPLo0WOyd2/mSUZA1ZIlR7NoUZMcX4+kFlUTOwZAqhFjL/V7YlO1gPbJq19OQx
	q54x1tuuVodxM2W3DErGaYzWh2qb9gCYVfmD+zfIu6Lem8K7pBnsKS6hnTm11mgPqoDXvDDjKW5
	ibDLcyQNy6PiZanaty6bkfLxHqlmJBoWusr0c4WtfAuwb+CGUN8rjWqFiC/Fu3N7WIsjzoG0SJ1
	9n5VxrI6poK9Y2lyRbVogIBNtE2UdApbMGeYfyjT/WP2PBYbbq/fk88HAmhaQDQXtuxwWzCVAPe
	3NGmZdRPCubo47vEQpktlz4VRMNaaItNS+BlXFD3VGFlYGV0C9egsFgg/Z32loHXPahhKBE8/Ay
	xgO2mn+yRdH7B8p9yWUPlb44S2sKvTsBtkjU7zD26qKJ5KnaVyjUy8up7XFrObNqH1zNcqbXZBw
	T0pbixwdq6WfR96U3lVjcUGBJFBXthOo=
X-Received: by 2002:a05:6214:dae:b0:91f:3230:2a4 with SMTP id 6a1803df08f44-921e2686ab6mr157828926d6.53.1796650645444;
        Mon, 07 Dec 2026 05:37:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm90464566d6.6.2026.12.07.05.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:37:24 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaYuC-0000000HZtm-0vp5;
	Mon, 07 Dec 2026 09:37:24 -0400
Date: Mon, 7 Dec 2026 09:37:24 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Leon Romanovsky <leon@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-input@vger.kernel.org, netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-bluetooth@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 10/17] driver core: Expose device trust authorization
 through sysfs
Message-ID: <20261207133724.GM1074888@ziepe.ca>
References: <20261105-device-trust-core-v1-0-1e536825b4eb@nvidia.com>
 <20261105-device-trust-core-v1-10-1e536825b4eb@nvidia.com>
 <yq5a33s9pogf.fsf@kernel.org>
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
In-Reply-To: <yq5a33s9pogf.fsf@kernel.org>

On Mon, Dec 07, 2026 at 12:27:52PM +0530, Aneesh Kumar K.V wrote:
> Leon Romanovsky <leon@kernel.org> writes:
> 
> > From: Leon Romanovsky <leonro@nvidia.com>
> 
>  [ ... 249 lines skipped ... ] 
> 
> > +static ssize_t trust_policy_store(struct device *dev,
> > +				  const struct device_attribute *attr,
> > +				  const char *buf, size_t count)
> > +{
> > +	int policy, ret;
> > +
> > +	policy = sysfs_match_string(device_trust_policy_names, buf);
> > +	if (policy < 0)
> > +		return policy;
> > +
> > +	ret = device_trust_set_policy(dev, policy);
> > +
> > +	return ret ? ret : count;
> > +}
> > +static DEVICE_ATTR_RW(trust_policy);
> > +
> 
> Should we have a bus-level callback here? For example, for a PCI device
> in a confidential-computing guest, the callback could reject a
> transition to the fully trusted state unless the device has been
> accepted through TDISP and is in the TDISP_RUN state.

Why?

It is a weird choice, but there is no technical reason to prevent a
user from selecting that configuration.

Realistically there won't often be a difference between adversarial
and full in a CC VM unless there is special driver support. There is
rarely a vIOMMU in a CC VM, and we already have forced swiotlb
protections.

Jason
