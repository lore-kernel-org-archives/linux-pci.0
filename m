Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830435;
	b=Iy/URHBxujOQ/PLPaSX3Oj0PsfhTTp6qrlIr5NFdQ7nZYi0+R6/FP+wnRBvInsdczRAw
	 jU2XanZtDbSc7RTq24Yd3F+j8WIvyHQ9jKWcGw4iqQQLtFgee8DsJtBYHoplzCA8o+Jg/
	 jrAr22+YPA9QVwZrWJOkAOazLtih0hpoAPSkpVU2bsc7uMIBxTw03lemZom5cDBMPAZJK
	 3/7QU1wL/A4VApJiDLdzVLEXp04WYvfxKc5w8+pCuxmsThnb2MkABK3aPmh8wAHqbU6Xm
	 1t8qxhdr+6Ur62COqT09JpbH47mh52RlfbCoLIBSG4yeSP24P6lbFeKIVDbqgngQt0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830435;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:User-Agent:
	 Reply-To:Subject:To:Cc:References:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=K/8A8qWCxDYffMoz7cJoXuPfjX8QfpRikbV2LLQ5ONc=;
	b=TXj5EwLaNIGugajBohjOni9GWRPMGpOZgpuVtL/flKX78Bq1b0quwuRciYOAr6j6WDJg
	 DFUUl03bEFL2LzlR4IrXMeem3BLrgo8SDg51hi6GbfUH9wKTuN6G8mjKbKjnz805n4mKm
	 V1fQSKmJEtGF9zLV5yHLEVmk2tEe2RFu1m5cAOSQc3bnk79Z32ENfGm0yimjwPnjs9e2j
	 mLTIB6iiy/b1x9uJAQ+tsw0k11POacayOKhdHayMq93x+CR6KJzKzmINSzla2ytL9Rz7i
	 emql9CwW+dzBZRJY2v+rGWAtgbgt8DK7rdI9KIqkG53gjJMsUTj8mwXeoxtSNcoLYMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF36606A31D;
	Wed,  9 Dec 2026 15:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: esmtpsz11t1796830377t985eaa04
X-QQ-Originating-IP: vTgRm3g9CkRe/oHbgtabJl2bfVJ13voK+W45LKU4BGc=
Received: from [127.0.0.1] ( [180.159.160.209])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 23:32:55 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2623183950336598580
Message-ID: <4CC29CA25B115432+4dffed77-f546-45e1-b801-ec44dd1ceb27@radxa.com>
Date: Wed, 9 Dec 2026 23:32:54 +0800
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
Reply-To: sophon@radxa.com
Subject: Re: [PATCH] PCI: Avoid bridge D3 on Qualcomm SC8280XP
To: Alex Robinson <alex@ironrobin.net>, Bjorn Helgaas <bhelgaas@google.com>,
 linux-pci@vger.kernel.org
Cc: Steev Klimaszewski <threeway@gmail.com>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208213516.3216-1-alex@ironrobin.net>
 <20261208213516.3216-2-alex@ironrobin.net>
From: Xilin Wu <sophon@radxa.com>
Organization: Radxa Computer (Shenzhen) Co., Ltd
In-Reply-To: <20261208213516.3216-2-alex@ironrobin.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: M83iEva+1QDBgii+3u/hYvGbheXKBdhvS9RkqrJJf2Qkq+hSSkQ1GxCz
	fTD+L4Jvgej/oxrAb0SPLfZuc29bvd70gdBPW6tK2+pffY5IiglRMLEyheog3mbHVqbeSSk
	VmU/dPuAutqvd2oY1ukLWc6Z9tASQQx9R/p1BcytOnnjMbTufBGiclsR/Pd83dPQyrt23xH
	erhU/YXGHYJ0wya3TFvESF2Y4NRqXUMKxm2gzoUC4JK1Vr2iYA1G09BTaXTVSpZyqtFTIZB
	u7B+39cfpMtSzO2gZehoU+x2LDvx51LUnk6dguQXj7sHM+3vh13d1V8vLlJmQ8J+WAzuBsB
	Ir07OmaRYZ1XfhJ3dzKPge7BfYca7wFG2npMfykG2nMBg6IvNFt7iVofsaqeMDkpbV0OAsl
	iv/6jfOWUptv2MNPd/daR9MVfJDXVO/TMMbN/Rc7S0TmSCfsx1F48Ic0HmtVfI8cMN7H/6G
	PkxuoXnbeXhST2YE5mWS9Bhq4N284f530pLgN3MMv7ZPBytEHJRCEywJyWgFm9X3kcSyS5p
	WP3yx0onax7Yl2pfcUN+scJGwp2Wub2SmpP74SIjBlkbPQmJ537+sAPZFaIAFHye67vqs6r
	kFe/4nG7PYtXEMrGYbr7h96QYc5dsZwBSZTs0isV3PjPHjlbW9JKttDqzQwLsZfEjU0SeTf
	uwmCn62PJKBB6cl3RV+6iFRgiE0kTj0Bx+Cpc7r6eJ5llxH74Huh1zrhvkhFBDgi0x4hByk
	xtjnO3np1hSDI0lbK1VcC3rQ+vJjognQLbrxoeflhARQ+XB4XDitSFvZ/xjvLakNDhPETgn
	soR2zmYEzHHNbXvUEzvrKjOOmLgFOgmeys7EgasHjwTFiHa0YAN8JtVEjsJMCSLDqbr5GZV
	k/2e/AhQXHu52yuWABSg/kEqvCmVr4iqId9VHmMbJC5VGmbqTX4n71h3Z7h9cKDrxyIMTey
	TF0/2pTCTl2QvD7vctXeolUzcImyf1e4FNveTrp+YWQyeN6GrA/MpDcUKUN/3+2c7uTOFsl
	sTU90RsFtKH01PWvLt6ZDIC1aUc6w=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

On 12/9/2026 5:35 AM, Alex Robinson wrote:
> Since commit d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable
> Root Ports on non-x86 platforms"), suspend entry crashes on Qualcomm
> SC8280XP systems when a Root Port enters D3.
> 
> Keep PCI bridges in D0 on SC8280XP until the controller-specific issue
> is understood and fixed.
> 
> Fixes: d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable Root Ports on non-x86 platforms")

Hi. Could you check if this patch fix the issue for you?

https://lore.kernel.org/all/20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com/

-- 
Best regards,
Xilin Wu <sophon@radxa.com>
